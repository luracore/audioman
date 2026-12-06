import QtQuick

Item {
    id: view

    implicitWidth: panel.implicitWidth
    implicitHeight: panel.implicitHeight

    signal closeRequested

    Panel {
        id: panel

        width: view.implicitWidth
        height: view.implicitHeight
        active: true

        onCloseRequested: view.closeRequested()
    }
}
