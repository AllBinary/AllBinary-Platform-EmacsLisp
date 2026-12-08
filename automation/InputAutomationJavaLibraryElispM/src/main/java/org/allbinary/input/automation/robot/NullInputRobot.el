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
;;;; package org.allbinary.input.automation.robot

(defclass NullInputRobot (AbstractInputRobot)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote NullInputRobot) (quote (InputRobotInterface )))

(defvar NullInputRobot.jcell_LIBRARY_NAME :jnone)
(defun NullInputRobot.jstatic_LIBRARY_NAME ()
  (when (eq NullInputRobot.jcell_LIBRARY_NAME :jnone) (setq NullInputRobot.jcell_LIBRARY_NAME nil) (setq NullInputRobot.jcell_LIBRARY_NAME "null"))
  NullInputRobot.jcell_LIBRARY_NAME)
(defun NullInputRobot.jset_LIBRARY_NAME (value) (setq NullInputRobot.jcell_LIBRARY_NAME value))
(gv-define-simple-setter NullInputRobot.jstatic_LIBRARY_NAME NullInputRobot.jset_LIBRARY_NAME)

(defvar NullInputRobot.jcell_NAME :jnone)
(defun NullInputRobot.jstatic_NAME ()
  (when (eq NullInputRobot.jcell_NAME :jnone) (setq NullInputRobot.jcell_NAME nil) (setq NullInputRobot.jcell_NAME "NULL"))
  NullInputRobot.jcell_NAME)
(defun NullInputRobot.jset_NAME (value) (setq NullInputRobot.jcell_NAME value))
(gv-define-simple-setter NullInputRobot.jstatic_NAME NullInputRobot.jset_NAME)

    
(defun NullInputRobot.jnew_0 ()
  (let ((this (make-instance 'NullInputRobot)))
    (NullInputRobot.jinit_0 this)
    this))

(defun NullInputRobot.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbstractInputRobot" 1 this nil)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this NullInputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullInputRobot.jstatic_NAME)))))

    
(unless (fboundp 'jm_getHelpSet_0) (cl-defgeneric jm_getHelpSet_0 (this)))
(cl-defmethod jm_getHelpSet_0 ((this NullInputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getMousePoint_0) (cl-defgeneric jm_getMousePoint_0 (this)))
(cl-defmethod jm_getMousePoint_0 ((this NullInputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PointFactory.jm_getInstance_2 0 0)))))

    
(unless (fboundp 'jm_keyPress_1) (cl-defgeneric jm_keyPress_1 (this p1)))
(cl-defmethod jm_keyPress_1 ((this NullInputRobot) l_keycode)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "KeyCode: " (JR.str l_keycode)) this "keyPress"))))

    
(unless (fboundp 'jm_keyRelease_1) (cl-defgeneric jm_keyRelease_1 (this p1)))
(cl-defmethod jm_keyRelease_1 ((this NullInputRobot) l_keycode)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "KeyCode: " (JR.str l_keycode)) this "keyRelease"))))

    
(unless (fboundp 'jm_mouseMove_2) (cl-defgeneric jm_mouseMove_2 (this p1 p2)))
(cl-defmethod jm_mouseMove_2 ((this NullInputRobot) l_x l_y)
  (if (or (and l_x (with-no-warnings (cl-next-method-p)) (cl-find-class 'Integer) (not (JR.instanceOf l_x 'Integer))) (and l_y (with-no-warnings (cl-next-method-p)) (cl-find-class 'Integer) (not (JR.instanceOf l_y 'Integer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "X: " (JR.str l_x)) " Y: ") (JR.str l_y)) this "mouseMove")))))

    
(unless (fboundp 'jm_mousePress_1) (cl-defgeneric jm_mousePress_1 (this p1)))
(cl-defmethod jm_mousePress_1 ((this NullInputRobot) l_buttons)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Buttons: " (JR.str l_buttons)) this "mousePress"))))

    
(unless (fboundp 'jm_mouseRelease_1) (cl-defgeneric jm_mouseRelease_1 (this p1)))
(cl-defmethod jm_mouseRelease_1 ((this NullInputRobot) l_buttons)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Buttons: " (JR.str l_buttons)) this "mouseRelease"))))

    
(unless (fboundp 'jm_createScreenCapture_1) (cl-defgeneric jm_createScreenCapture_1 (this p1)))
(cl-defmethod jm_createScreenCapture_1 ((this NullInputRobot) l_screenRect)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_delay_1) (cl-defgeneric jm_delay_1 (this p1)))
(cl-defmethod jm_delay_1 ((this NullInputRobot) l_ms)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getAutoDelay_0) (cl-defgeneric jm_getAutoDelay_0 (this)))
(cl-defmethod jm_getAutoDelay_0 ((this NullInputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i32 (- 1))))))

    
(unless (fboundp 'jm_getPixelColor_2) (cl-defgeneric jm_getPixelColor_2 (this p1 p2)))
(cl-defmethod jm_getPixelColor_2 ((this NullInputRobot) l_x l_y)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isAutoWaitForIdle_0) (cl-defgeneric jm_isAutoWaitForIdle_0 (this)))
(cl-defmethod jm_isAutoWaitForIdle_0 ((this NullInputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_mouseWheel_1) (cl-defgeneric jm_mouseWheel_1 (this p1)))
(cl-defmethod jm_mouseWheel_1 ((this NullInputRobot) l_wheelAmt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setAutoDelay_1) (cl-defgeneric jm_setAutoDelay_1 (this p1)))
(cl-defmethod jm_setAutoDelay_1 ((this NullInputRobot) l_ms)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setAutoWaitForIdle_1) (cl-defgeneric jm_setAutoWaitForIdle_1 (this p1)))
(cl-defmethod jm_setAutoWaitForIdle_1 ((this NullInputRobot) l_isOn)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this NullInputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "DirectXWindowsInputRobot"))))

    
(unless (fboundp 'jm_waitForIdle_0) (cl-defgeneric jm_waitForIdle_0 (this)))
(cl-defmethod jm_waitForIdle_0 ((this NullInputRobot))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_mouseMove_1) (cl-defgeneric jm_mouseMove_1 (this p1)))
(cl-defmethod jm_mouseMove_1 ((this NullInputRobot) l_point)
  (if (or (and l_point (with-no-warnings (cl-next-method-p)) (cl-find-class 'Point) (not (JR.instanceOf l_point 'Point)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbstractInputRobot) (function jm_mouseMove_1) this l_point)))))

    
(unless (fboundp 'jm_mouseMoveToTarget_1) (cl-defgeneric jm_mouseMoveToTarget_1 (this p1)))
(cl-defmethod jm_mouseMoveToTarget_1 ((this NullInputRobot) l_rectangle)
  (if (or (and l_rectangle (with-no-warnings (cl-next-method-p)) (cl-find-class 'Rectangle) (not (JR.instanceOf l_rectangle 'Rectangle)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbstractInputRobot) (function jm_mouseMoveToTarget_1) this l_rectangle)))))

    
(unless (fboundp 'jm_mouseMoveToTarget_3) (cl-defgeneric jm_mouseMoveToTarget_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseMoveToTarget_3 ((this NullInputRobot) l_rectangle l_x l_y)
  (if (or (and l_rectangle (with-no-warnings (cl-next-method-p)) (cl-find-class 'Rectangle) (not (JR.instanceOf l_rectangle 'Rectangle))) (and l_x (with-no-warnings (cl-next-method-p)) (cl-find-class 'Integer) (not (JR.instanceOf l_x 'Integer))) (and l_y (with-no-warnings (cl-next-method-p)) (cl-find-class 'Integer) (not (JR.instanceOf l_y 'Integer)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote AbstractInputRobot) (function jm_mouseMoveToTarget_3) this l_rectangle l_x l_y)))))
(JR.inheritStatics "NullInputRobot" "AbstractInputRobot")
(JR.inheritStatics "NullInputRobot" "InputRobotInterface")


(JR.classPackage "NullInputRobot" "org.allbinary.input.automation.robot")

