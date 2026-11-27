#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>

class Backend : public QObject {
    Q_OBJECT

    public:
        void createBlankTab();

    private:
        void createTab(QString name);
};

#endif // BACKEND_H
