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

(defclass FormInputProcessor (InputProcessor)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_gameKeyEventFactory :initform nil)
   (f_downKeyEventHandler :initform nil)
   (f_upGameKeyEventHandler :initform nil)
   (f_inputFactory :initform nil)
   (f_platformKeyFactory :initform nil)
   (f_allBinaryGameCanvas :initform nil)))

    
(defun FormInputProcessor.jnew_1 (l_allBinaryGameCanvas)
  (let ((this (make-instance 'FormInputProcessor)))
    (FormInputProcessor.jinit_1 this l_allBinaryGameCanvas)
    this))

(defun FormInputProcessor.jinit_1 (this l_allBinaryGameCanvas)
  (JR.superInit "InputProcessor" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_gameKeyEventFactory) (GameKeyEventFactory.jm_getInstance_0))
    (setf (slot-value this 'f_downKeyEventHandler) (DownKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_upGameKeyEventHandler) (UpGameKeyEventHandler.jm_getInstance_0))
    (setf (slot-value this 'f_inputFactory) (InputFactory.jm_getInstance_0))
    (setf (slot-value this 'f_platformKeyFactory) (PlatformKeyFactory.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_allBinaryGameCanvas) l_allBinaryGameCanvas)))
  this)

    
(unless (fboundp 'jm_keyPressedByDevice_2) (cl-defgeneric jm_keyPressedByDevice_2 (this p1 p2)))
(cl-defmethod jm_keyPressedByDevice_2 ((this FormInputProcessor) l_keyCode l_deviceId)
  (let (l_input l_gameKeyEvent)
    (cl-block jreturn
        (condition-case jcaught (progn
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_inputFactory) 'f_KEY_CODE_LABEL)) l_keyCode) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (slot-value (JR.lexicalField this 'f_inputFactory) 'f_DEVICE_ID_LABEL)) l_deviceId)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_KEY_PRESSED))
            (setf l_input (jm_getInstanceById_1 (JR.lexicalField this 'f_inputFactory) l_keyCode))
            (setf l_gameKeyEvent (jm_getInstanceForInput_2 (JR.lexicalField this 'f_gameKeyEventFactory) (JR.lexicalField this 'f_allBinaryGameCanvas) l_input))
            (jm_fireEventForGameKeyEvent_1 (JR.lexicalField this 'f_downKeyEventHandler) l_gameKeyEvent)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ADD_KEY_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_keyReleasedByDevice_3) (cl-defgeneric jm_keyReleasedByDevice_3 (this p1 p2 p3)))
(cl-defmethod jm_keyReleasedByDevice_3 ((this FormInputProcessor) l_canvas l_keyCode l_deviceId)
  (if (or (and l_canvas (with-no-warnings (cl-next-method-p)) (cl-find-class 'Canvas) (not (JR.instanceOf l_canvas 'Canvas)))) (cl-call-next-method)
  (let (l_input l_gameKey l_gameKeyEventSourceInterface l_gameKeyEvent)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_input (jm_getInstanceById_1 (JR.lexicalField this 'f_inputFactory) l_keyCode))
            (if (jm_isEnter_1 (JR.lexicalField this 'f_platformKeyFactory) l_input)
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (JR.lexicalField this 'f_inputFactory) 'f_KEY_CODE_LABEL)) l_keyCode) (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE)) (slot-value (JR.lexicalField this 'f_inputFactory) 'f_DEVICE_ID_LABEL)) l_deviceId)) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_KEY_RELEASED))
                (setf l_gameKey (slot-value (GameKeyFactory.jm_getInstance_0) 'f_KEY_NUM0))
                (setf l_gameKeyEventSourceInterface l_canvas)
                (setf l_gameKeyEvent (jm_getInstanceForInput_2 (JR.lexicalField this 'f_gameKeyEventFactory) l_gameKeyEventSourceInterface l_gameKey))
                (jm_fireEvent_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_gameKeyEvent)
                (jm_fireEvent_1 (jm_getInstanceForDevice_1 (JR.lexicalField this 'f_upGameKeyEventHandler) l_deviceId) l_gameKeyEvent)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_gameInputStrings) 'f_ADD_KEY_EVENT) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))))
(JR.inheritStatics "FormInputProcessor" "InputProcessor")


(JR.classPackage "FormInputProcessor" "org.allbinary.game.displayable.canvas")

