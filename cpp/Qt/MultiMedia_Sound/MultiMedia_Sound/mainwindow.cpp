#include "mainwindow.h"
#include "ui_mainwindow.h"

#include <QPushButton>
#include <QTime>
#include <QDebug>
#include <QRandomGenerator> 
#include <QMap> 
#include <QPair> 

// static 
bool MainWindow::sc_bPlayingSoundEffect = true;

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent)
    , ui(new Ui::MainWindow)
    , m_timer( this )
    , m_pSoundPlayer( nullptr )
    , m_mp3Grps{
        QUrl("qrc:///audio/3_2_1_Go.mp3"), // 7 s    [0]
        QUrl("qrc:///audio/c4boom.mp3"), // 20 s     [1]
        QUrl("qrc:///audio/secTick1.mp3"), // 5 s    [2]
        QUrl("qrc:///audio/secTick2.mp3"), // 11 s   [3]
        QUrl("qrc:///audio/click_Forbidden.mp3"), // 0.9 s    [4]
        QUrl("qrc:///audio/click_Silencely.mp3"), // 0.9 s    [5]
        QUrl("qrc:///audio/short1s.wav"), // 0.9 s              [6]
        QUrl("qrc:///audio/hurry_up.mp3"), // 1 s             [7]
        QUrl("qrc:///audio/win_Reward.mp3"),  // 4s           [8]
        QUrl("qrc:///audio/long14s.mp3"), // 14 s              [9]
    }
    , m_soundTag(0)
{
    ui->setupUi(this);

    m_timer.setTimerType( Qt::PreciseTimer );
    m_timer.setSingleShot( false );
    m_timer.setInterval( 1000 );

    m_pSoundPlayer = new QMediaPlayer( this );
    connect(m_pSoundPlayer, &QMediaPlayer::mediaStatusChanged, this, &MainWindow::on_mediaStatusChanged );

    connect(&m_timer, &QTimer::timeout, this, &MainWindow::on_timerKick );

    m_timer.start( 1000 ); // every one second

    QString importantInfo = R"(=================================
Qt Play Audio / Sound   ( *.wav, *.mp3 are both supported )
=================================
)";

    ui->importantNotes->setPlainText(importantInfo);




}

MainWindow::~MainWindow()
{
    delete ui;
}




void MainWindow::on_timerKick()
{
    // minute range
    static QMap<int, QPair<int,int> > g_minMap {
        { 1, qMakePair(20,24) }, // 5 mins
        { 2, qMakePair(25,28) }, // 4 mins
        { 3, qMakePair(29,29) }, // last min

        { 4, qMakePair(50,54) }, // 5 mins
        { 5, qMakePair(55,58) }, // 4 mins
        { 6, qMakePair(59,59) }, // last min
    };


    QTime currentTime = QTime::currentTime();
    int i_hour = currentTime.hour(); QString strH;  if ( i_hour < 10 ) { strH = QString("0%1").arg( i_hour ); } else { strH = QString("%1").arg( i_hour ); }
    int i_min = currentTime.minute(); QString strM; if ( i_min  < 10 ) { strM = QString("0%1").arg( i_min  ); } else { strM = QString("%1").arg( i_min ); }
    int i_sec = currentTime.second(); QString strS; if ( i_sec  < 10 ) { strS = QString("0%1").arg( i_sec  ); } else { strS = QString("%1").arg( i_sec ); }
    QString text = QString("%1 : %2 : %3").arg( strH ).arg( strM ).arg( strS );
    // qDebug() << "Time Kick : " << text ;
    ui->timeLabel->setText( text );


    if ( !MainWindow::sc_bPlayingSoundEffect ) {
        return;
    }
    ////////////////////////////////////////////////////////////////////////////////////////////////////////
    //
    // Play Audio CountDown
    //
    ////////////////////////////////////////////////////
    m_soundTag = -1;
    auto bHitCondition = true;

    int i_flag = 0;
    for( auto it = g_minMap.begin(); it!=g_minMap.end(); ++it ) {
        if ( i_min >= it.value().first &&  i_min <= it.value().second ) {
            i_flag = it.key();
            break;
        }
    }

    if ( i_flag == 3 || i_flag == 6 ) {
        if ( i_sec == 0 ) {
            m_soundTag = 8; // Last Win_Reward
        } else if ( i_sec >= 5 && i_sec <=18 ) {
            m_soundTag = 4; // Forbidden mp3 
        } else if ( i_sec == 19 ) {
            m_soundTag = 1; // c4 boom for 18 s
        } else if ( i_sec>=37 && i_sec<=49 ) {
            m_soundTag = 6; // short 1 s 
        } else if ( i_sec>=50 && i_sec<=59 ) {
            m_soundTag = 7; // hurry-up 
        } 
    } else if ( i_flag==2 || i_flag == 5 ) {
        if ( i_sec == 41 ) {
            m_soundTag = 1; // c4 boom for 20 s
        } else if ( i_sec == 0 || i_sec == 13 ) {
            m_soundTag = 3; // time tick for 11 secs
        } else if ( i_sec == 26 ) {
            m_soundTag = 9; // long-14-s
        }
    } else if ( i_flag == 1 || i_flag == 4 ) {
        if ( i_min == 24 || i_min == 54 ) {
            if ( i_sec == 38 ) {
                m_soundTag = 1;  // c4 boom for 20 s
            }
        } else if ( i_sec == 52 ) {
            m_soundTag = 0;  // 3-2-1 Go
        }
    } else {
        if (  i_sec == 48 && ((i_min >= 16 && i_min<=19) || (i_min >=46 && i_min<=49))  ) {
            int vIdx[4] = { 2, 3, 7, 5 };
            auto ranNumber = QRandomGenerator::global()->generate();
            m_soundTag = vIdx[ranNumber % 4];
        } else {
            bHitCondition = false;
        }
    }

    if ( bHitCondition && (m_soundTag>=0 && m_soundTag < 10) ) {
        auto playedState = m_pSoundPlayer->state();
        if ( playedState != QMediaPlayer::StoppedState ) {
            m_pSoundPlayer->stop();
        }
        
        m_pSoundPlayer->setMedia( m_mp3Grps[m_soundTag] );
        m_pSoundPlayer->setVolume( m_soundTag==4 ? 80 : 50 );
        m_pSoundPlayer->play();
    }
}


void MainWindow::on_mediaStatusChanged(QMediaPlayer::MediaStatus status)
{
    Q_UNUSED(status)
    // if ( status == QMediaPlayer::EndOfMedia ) {
    //     // TODO
    // }
}


void MainWindow::on_muteBox_stateChanged(int arg1)
{
    if ( m_pSoundPlayer!=nullptr ) {
        m_pSoundPlayer->setMuted(arg1!=0);
    }
}
