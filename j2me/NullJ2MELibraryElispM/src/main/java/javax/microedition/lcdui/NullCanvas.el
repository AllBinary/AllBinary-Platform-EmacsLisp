;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package javax.microedition.lcdui

(defclass NullCanvas (Canvas)
  ())

(defvar NullCanvas.jcell_NULL_CANVAS :jnone)
(defun NullCanvas.jstatic_NULL_CANVAS ()
  (when (eq NullCanvas.jcell_NULL_CANVAS :jnone) (setq NullCanvas.jcell_NULL_CANVAS nil) (setq NullCanvas.jcell_NULL_CANVAS (NullCanvas.jnew_0)))
  NullCanvas.jcell_NULL_CANVAS)
(defun NullCanvas.jset_NULL_CANVAS (value) (setq NullCanvas.jcell_NULL_CANVAS value))
(gv-define-simple-setter NullCanvas.jstatic_NULL_CANVAS NullCanvas.jset_NULL_CANVAS)

    
(defun NullCanvas.jnew_0 ()
  (let ((this (make-instance 'NullCanvas)))
    (NullCanvas.jinit_0 this)
    this))

(defun NullCanvas.jinit_0 (this)
  (JR.superInit "Canvas" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setFullScreenMode_1) (cl-defgeneric jm_setFullScreenMode_1 (this p1)))
(cl-defmethod jm_setFullScreenMode_1 ((this NullCanvas) l_mode)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_sizeChanged_2) (cl-defgeneric jm_sizeChanged_2 (this p1 p2)))
(cl-defmethod jm_sizeChanged_2 ((this NullCanvas) l_w l_h)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getCommandStack_0) (cl-defgeneric jm_getCommandStack_0 (this)))
(cl-defmethod jm_getCommandStack_0 ((this NullCanvas))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isCommand_1) (cl-defgeneric jm_isCommand_1 (this p1)))
(cl-defmethod jm_isCommand_1 ((this NullCanvas) l_command)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_addCommand_1) (cl-defgeneric jm_addCommand_1 (this p1)))
(cl-defmethod jm_addCommand_1 ((this NullCanvas) l_command)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_removeCommand_1) (cl-defgeneric jm_removeCommand_1 (this p1)))
(cl-defmethod jm_removeCommand_1 ((this NullCanvas) l_command)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_removeAllCommands_0) (cl-defgeneric jm_removeAllCommands_0 (this)))
(cl-defmethod jm_removeAllCommands_0 ((this NullCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setCommandListener_1) (cl-defgeneric jm_setCommandListener_1 (this p1)))
(cl-defmethod jm_setCommandListener_1 ((this NullCanvas) l_l)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getCustomCommandListener_0) (cl-defgeneric jm_getCustomCommandListener_0 (this)))
(cl-defmethod jm_getCustomCommandListener_0 ((this NullCanvas))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isPaused_0) (cl-defgeneric jm_isPaused_0 (this)))
(cl-defmethod jm_isPaused_0 ((this NullCanvas))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_removePauseCommand_0) (cl-defgeneric jm_removePauseCommand_0 (this)))
(cl-defmethod jm_removePauseCommand_0 ((this NullCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_pause_0) (cl-defgeneric jm_pause_0 (this)))
(cl-defmethod jm_pause_0 ((this NullCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_unPause_0) (cl-defgeneric jm_unPause_0 (this)))
(cl-defmethod jm_unPause_0 ((this NullCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this NullCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this NullCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_destroy_0) (cl-defgeneric jm_destroy_0 (this)))
(cl-defmethod jm_destroy_0 ((this NullCanvas))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setPaused_1) (cl-defgeneric jm_setPaused_1 (this p1)))
(cl-defmethod jm_setPaused_1 ((this NullCanvas) l_isPaused)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_pointerDragged_2) (cl-defgeneric jm_pointerDragged_2 (this p1 p2)))
(cl-defmethod jm_pointerDragged_2 ((this NullCanvas) l_x l_y)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_pointerPressed_2) (cl-defgeneric jm_pointerPressed_2 (this p1 p2)))
(cl-defmethod jm_pointerPressed_2 ((this NullCanvas) l_x l_y)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_pointerReleased_2) (cl-defgeneric jm_pointerReleased_2 (this p1 p2)))
(cl-defmethod jm_pointerReleased_2 ((this NullCanvas) l_x l_y)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "NullCanvas" "Canvas")


(JR.classPackage "NullCanvas" "javax.microedition.lcdui")

