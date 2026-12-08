;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.displayable

(defclass MyCanvas (Canvas)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_canvasStrings :initform nil)
   (f_stringUtil :initform nil)
   (f_displayInfo :initform nil)
   (f_name :initform nil)
   (f_childNameList :initform nil)
   (f_commandStack :initform nil)
   (f_commandListener :initform nil)
   (f_paused :initform nil)
   (f_touchME :initform nil)))

(JR.registerInterfaces (quote MyCanvas) (quote (DisplayableInterface MyCommandInterface )))

    
(defun MyCanvas.jnew_2 (l_name l_childNameList)
  (let ((this (make-instance 'MyCanvas)))
    (MyCanvas.jinit_2 this l_name l_childNameList)
    this))

(defun MyCanvas.jinit_2 (this l_name l_childNameList)
  (JR.superInit "Canvas" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_canvasStrings) (CanvasStrings.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_displayInfo) (DisplayInfoSingleton.jm_getInstance_0))
    
    
    
    (setf (slot-value this 'f_commandListener) (NullCommandListener.jstatic_NULL_COMMAND_LISTENER))
    
    (setf (slot-value this 'f_touchME) (TouchJ2ME.jnew_0))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_update_2 (JR.lexicalField this 'f_displayInfo) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_childNameList) l_childNameList)
        (setf (JR.lexicalField this 'f_commandStack) (jm_createStack_0 (StdUtil.jm_getInstance_0)))))
  this)

    
(unless (fboundp 'jm_getWidth_0) (cl-defgeneric jm_getWidth_0 (this)))
(cl-defmethod jm_getWidth_0 ((this MyCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Canvas) (function jm_getWidth_0) this)))))

    
(unless (fboundp 'jm_getHeight_0) (cl-defgeneric jm_getHeight_0 (this)))
(cl-defmethod jm_getHeight_0 ((this MyCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote Canvas) (function jm_getHeight_0) this)))))

    
(unless (fboundp 'jm_setFullScreenMode_1) (cl-defgeneric jm_setFullScreenMode_1 (this p1)))
(cl-defmethod jm_setFullScreenMode_1 ((this MyCanvas) l_mode)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Canvas) (function jm_setFullScreenMode_1) this l_mode)
        (jm_update_2 (JR.lexicalField this 'f_displayInfo) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_SET_FULL_SCREEN_MODE)))))

    
(unless (fboundp 'jm_sizeChanged_2) (cl-defgeneric jm_sizeChanged_2 (this p1 p2)))
(cl-defmethod jm_sizeChanged_2 ((this MyCanvas) l_w l_h)
  (let ()
    (cl-block jreturn
        (jm_update_2 (JR.lexicalField this 'f_displayInfo) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_SIZE_CHANGED)))))

    
(unless (fboundp 'jm_getCommandStack_0) (cl-defgeneric jm_getCommandStack_0 (this)))
(cl-defmethod jm_getCommandStack_0 ((this MyCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_commandStack)))))

    
(unless (fboundp 'jm_isCommand_1) (cl-defgeneric jm_isCommand_1 (this p1)))
(cl-defmethod jm_isCommand_1 ((this MyCanvas) l_command)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_commandStack) l_command)))))

    
(unless (fboundp 'jm_addCommand_1) (cl-defgeneric jm_addCommand_1 (this p1)))
(cl-defmethod jm_addCommand_1 ((this MyCanvas) l_command)
  (let ()
    (cl-block jreturn
        (if (not (jm_contains_1 (JR.lexicalField this 'f_commandStack) l_command))
            (progn
            (jm_push_1 (JR.lexicalField this 'f_commandStack) l_command)
            (JR.superCall (quote Canvas) (function jm_addCommand_1) this l_command))))))

    
(unless (fboundp 'jm_removeCommand_1) (cl-defgeneric jm_removeCommand_1 (this p1)))
(cl-defmethod jm_removeCommand_1 ((this MyCanvas) l_command)
  (let ()
    (cl-block jreturn
        (jm_removeElement_1 (JR.lexicalField this 'f_commandStack) l_command)
        (JR.superCall (quote Canvas) (function jm_removeCommand_1) this l_command))))

    
(unless (fboundp 'jm_removeAllCommands_0) (cl-defgeneric jm_removeAllCommands_0 (this)))
(cl-defmethod jm_removeAllCommands_0 ((this MyCanvas))
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_commandStack)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (JR.superCall (quote Canvas) (function jm_removeCommand_1) this (jm_pop_0 (JR.lexicalField this 'f_commandStack))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_setCommandListener_1) (cl-defgeneric jm_setCommandListener_1 (this p1)))
(cl-defmethod jm_setCommandListener_1 ((this MyCanvas) l_l)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote Canvas) (function jm_setCommandListener_1) this l_l)
        (setf (JR.lexicalField this 'f_commandListener) l_l))))

    
(unless (fboundp 'jm_getCustomCommandListener_0) (cl-defgeneric jm_getCustomCommandListener_0 (this)))
(cl-defmethod jm_getCustomCommandListener_0 ((this MyCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_commandListener)))))

    
(unless (fboundp 'jm_isPaused_0) (cl-defgeneric jm_isPaused_0 (this)))
(cl-defmethod jm_isPaused_0 ((this MyCanvas))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_paused)))))

    
(unless (fboundp 'jm_removePauseCommand_0) (cl-defgeneric jm_removePauseCommand_0 (this)))
(cl-defmethod jm_removePauseCommand_0 ((this MyCanvas))
  (let ()
    (cl-block jreturn
        (jm_removeCommand_1 this (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_PAUSE_COMMAND)))))

    
(unless (fboundp 'jm_pause_0) (cl-defgeneric jm_pause_0 (this)))
(cl-defmethod jm_pause_0 ((this MyCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_PAUSE))
        (jm_removePauseCommand_0 this)
        (jm_addCommand_1 this (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_RESUME_COMMAND))
        (jm_setPaused_1 this t))))

    
(unless (fboundp 'jm_unPause_0) (cl-defgeneric jm_unPause_0 (this)))
(cl-defmethod jm_unPause_0 ((this MyCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_canvasStrings) 'f_UN_PAUSE))
        (jm_removeCommand_1 this (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_RESUME_COMMAND))
        (jm_addCommand_1 this (slot-value (MyCommandsFactory.jm_getInstance_0) 'f_PAUSE_COMMAND))
        (jm_setPaused_1 this nil))))

    
(unless (fboundp 'jm_process_0) (cl-defgeneric jm_process_0 (this)))
(cl-defmethod jm_process_0 ((this MyCanvas))
  (let ()
    (cl-block jreturn
        (jm_process_0 (JR.lexicalField this 'f_displayInfo)))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this MyCanvas) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_draw_1) (cl-defgeneric jm_draw_1 (this p1)))
(cl-defmethod jm_draw_1 ((this MyCanvas) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_hasChild_1) (cl-defgeneric jm_hasChild_1 (this p1)))
(cl-defmethod jm_hasChild_1 ((this MyCanvas) l_displayable)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_contains_1 (JR.lexicalField this 'f_childNameList) (slot-value l_displayable 'f_name))))))

    
(unless (fboundp 'jm_destroy_0) (cl-defgeneric jm_destroy_0 (this)))
(cl-defmethod jm_destroy_0 ((this MyCanvas))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Destroyed MyCanvas" this "destroy"))))

    
(unless (fboundp 'jm_setPaused_1) (cl-defgeneric jm_setPaused_1 (this p1)))
(cl-defmethod jm_setPaused_1 ((this MyCanvas) l_isPaused)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_paused) l_isPaused))))

    
(unless (fboundp 'jm_keyPressedByDevice_2) (cl-defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyPressedByDevice_2 ((this MyCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_keyRepeatedByDevice_2) (cl-defgeneric jm_keyRepeatedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyRepeatedByDevice_2 ((this MyCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_keyReleasedByDevice_2) (cl-defgeneric jm_keyReleasedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyReleasedByDevice_2 ((this MyCanvas) l_keyCode l_deviceId)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_pointerDragged_2) (cl-defgeneric jm_pointerDragged_2 (this p1 p2)))
(cl-defmethod jm_pointerDragged_2 ((this MyCanvas) l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_pointerDragged_2 (JR.lexicalField this 'f_touchME) l_x l_y))))

    
(unless (fboundp 'jm_pointerPressed_2) (cl-defgeneric jm_pointerPressed_2 (this p1 p2)))
(cl-defmethod jm_pointerPressed_2 ((this MyCanvas) l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_pointerPressed_2 (JR.lexicalField this 'f_touchME) l_x l_y))))

    
(unless (fboundp 'jm_pointerReleased_2) (cl-defgeneric jm_pointerReleased_2 (this p1 p2)))
(cl-defmethod jm_pointerReleased_2 ((this MyCanvas) l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_pointerReleased_2 (JR.lexicalField this 'f_touchME) l_x l_y))))

    
(unless (fboundp 'jm_nextSong_3) (cl-defgeneric jm_nextSong_3 (this p1 p2 p3)))
(cl-defmethod jm_nextSong_3 ((this MyCanvas) l_nextSongSound l_leftVolume l_rightVolume)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "MyCanvas" "Canvas")
(JR.inheritStatics "MyCanvas" "DisplayableInterface")
(JR.inheritStatics "MyCanvas" "MyCommandInterface")


(JR.classPackage "MyCanvas" "org.allbinary.graphics.displayable")

