#ifndef MAINWINDOW_H
#define MAINWINDOW_H

#include <QMainWindow>
#include <QTimer>
#include <QMediaPlayer>
#include <QUrl>


QT_BEGIN_NAMESPACE
namespace Ui { class MainWindow; }
QT_END_NAMESPACE

class MainWindow : public QMainWindow
{
    Q_OBJECT

public:
    MainWindow(QWidget *parent = nullptr);
    ~MainWindow();

private slots:
    void on_timerKick();
    void on_mediaStatusChanged(QMediaPlayer::MediaStatus status);

    void on_muteBox_stateChanged(int arg1);

private:
    Ui::MainWindow *ui;
    QTimer m_timer;

    QMediaPlayer*             m_pSoundPlayer;
    QUrl                      m_mp3Grps[10];

    int                       m_soundTag;

    static bool sc_bPlayingSoundEffect;

};
#endif // MAINWINDOW_H
