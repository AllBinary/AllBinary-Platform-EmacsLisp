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
;;;; package org.allbinary.game.displayable.canvas

(defclass GameCanvasInputProcessor (InputProcessor)
  ((f_logUtil :initform nil)
   (f_allBinaryGameCanvas :initform nil)
   (f_downGameKeyEventHandler :initform nil)
   (f_upGameKeyEventHandler :initform nil)
   (f_downKeyEventHandler :initform nil)
   (f_smallIntegerSingletonFactory :initform nil)
   (f_inputToGameKeyMapping :initform nil)
   (f_NONE :initform nil)
   (f_gameKeyEventFactory :initform nil)))

    
(defun GameCanvasInputProcessor.jnew_1 (l_allBinaryGameCanvas)
  (let ((this (make-instance 'GameCanvasInputProcessor)))
    (GameCanvasInputProcessor.jinit_1 this l_allBinaryGameCanvas)
    this))

(defun GameCanvasInputProcessor.jinit_1 (this l_allBinaryGameCanvas)
  (JR.superInit "InputProcessor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    (setf (slot-value this 'f_downGameKeyEventHandler) (DownGameKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_upGameKeyEventHandler) (UpGameKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_downKeyEventHandler) (DownKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_smallIntegerSingletonFactory) (SmallIntegerSingletonFactory.jm_getInstance_0))
    (setf (slot-value this 'f_inputToGameKeyMapping) (jm_getInputMapping_0 (jm_getPersistentInputMappingInstance_0 (PlatformInputMappingFactory.jm_getInstance_0))))
    (setf (slot-value this 'f_NONE) (slot-value (GameKeyFactory.jm_getInstance_0) 'f_NONE))
    (setf (slot-value this 'f_gameKeyEventFactory) (GameKeyEventFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allBinaryGameCanvas) l_allBinaryGameCanvas)
        (jm_init_1 (JR.lexicalField this 'f_inputToGameKeyMapping) (JR.lexicalField this 'f_allBinaryGameCanvas))))
  this)

    
(unless (fboundp 'jm_keyPressedByDevice_2) (cl-defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyPressedByDevice_2 ((this GameCanvasInputProcessor) l_keyCode l_deviceId)
  (let (l_gameKey l_gameKeyEvent l_keyCodeAsInteger)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameKey (jm_getInstanceForCanvas_2 (JR.lexicalField this 'f_inputToGameKeyMapping) (JR.lexicalField this 'f_allBinaryGameCanvas) l_keyCode))
            (if (not (eq l_gameKey (JR.lexicalField this 'f_NONE)))
                (progn
                (setf l_gameKeyEvent (jm_getInstanceForInput_2 (JR.lexicalField this 'f_gameKeyEventFactory) (JR.lexicalField this 'f_allBinaryGameCanvas) l_gameKey))
                (jm_fireEvent_1 (JR.lexicalField this 'f_downGameKeyEventHandler) l_gameKeyEvent)
                (jm_fireEvent_1 (jm_getInstanceForDevice_1 (JR.lexicalField this 'f_downGameKeyEventHandler) l_deviceId) l_gameKeyEvent))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_NO_KEY)) l_keyCode)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ADD_KEY_EVENT))))
            (setf l_keyCodeAsInteger (jm_getAtNoThrow_1 (JR.lexicalField this 'f_smallIntegerSingletonFactory) l_keyCode))
            (jm_fireEventI_1 (JR.lexicalField this 'f_downKeyEventHandler) l_keyCodeAsInteger)
            (jm_fireEventI_1 (jm_getInstanceForDevice_1 (JR.lexicalField this 'f_downKeyEventHandler) l_deviceId) l_keyCodeAsInteger)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Key Event Error" this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ADD_KEY_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_keyReleasedByDevice_3) (cl-defgeneric jm_keyReleasedByDevice_3 (this p1 p2 p3)))
(cl-defmethod jm_keyReleasedByDevice_3 ((this GameCanvasInputProcessor) l_canvas l_keyCode l_deviceId)
  (if (or (and l_canvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'Canvas) (not (JR.instanceOf l_canvas 'Canvas)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_removeGameKeyEvent_4 this l_canvas l_keyCode l_deviceId nil)))))

    
(unless (fboundp 'jm_removeGameKeyEvent_4) (cl-defgeneric jm_removeGameKeyEvent_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_removeGameKeyEvent_4 ((this GameCanvasInputProcessor) l_canvas l_keyCode l_deviceId l_repeated)
  (let (l_gameKey l_gameKeyEventSourceInterface l_gameKeyEvent)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameKey (jm_getInstanceForCanvas_2 (JR.lexicalField this 'f_inputToGameKeyMapping) l_canvas l_keyCode))
            (if (not (eq l_gameKey (JR.lexicalField this 'f_NONE)))
                (progn
                (setf l_gameKeyEventSourceInterface l_canvas)
                (setf l_gameKeyEvent (jm_getInstanceForInput_2 (JR.lexicalField this 'f_gameKeyEventFactory) l_gameKeyEventSourceInterface l_gameKey))
                (jm_fireEvent_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_gameKeyEvent)
                (jm_fireEvent_1 (jm_getInstanceForDevice_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_deviceId) l_gameKeyEvent))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_NO_KEY)) l_keyCode)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_REMOVE_KEY_EVENT))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Key Event Error" this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_REMOVE_KEY_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "GameCanvasInputProcessor" "InputProcessor")


(JR.classPackage "GameCanvasInputProcessor" "org.allbinary.game.displayable.canvas")

