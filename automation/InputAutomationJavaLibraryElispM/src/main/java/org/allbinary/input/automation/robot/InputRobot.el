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

(defclass InputRobot (JObject)
  ((f_logUtil :initform nil)
   (f_robot :initform nil)))

(JR.registerInterfaces (quote InputRobot) (quote (InputRobotInterface )))

(defvar InputRobot.jcell_NAME :jnone)
(defun InputRobot.jstatic_NAME ()
  (when (eq InputRobot.jcell_NAME :jnone) (setq InputRobot.jcell_NAME nil) (setq InputRobot.jcell_NAME "Java Robot"))
  InputRobot.jcell_NAME)
(defun InputRobot.jset_NAME (value) (setq InputRobot.jcell_NAME value))
(gv-define-simple-setter InputRobot.jstatic_NAME InputRobot.jset_NAME)

    
(defun InputRobot.jnew_1 (l_graphicsDevice)
  (let ((this (make-instance 'InputRobot)))
    (InputRobot.jinit_1 this l_graphicsDevice)
    this))

(defun InputRobot.jinit_1 (this l_graphicsDevice)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_robot) (Robot.jnew_1 l_graphicsDevice))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this InputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputRobot.jstatic_NAME)))))

    
(unless (fboundp 'jm_getHelpSet_0) (cl-defgeneric jm_getHelpSet_0 (this)))
(cl-defmethod jm_getHelpSet_0 ((this InputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getMousePoint_0) (cl-defgeneric jm_getMousePoint_0 (this)))
(cl-defmethod jm_getMousePoint_0 ((this InputRobot))
  (let (l_point)
    (cl-block jreturn
        (setf l_point (jm_getLocation_0 (MouseInfo.jm_getPointerInfo_0)))
        (cl-return-from jreturn l_point))))

    
(unless (fboundp 'jm_mouseMoveToTarget_3) (cl-defgeneric jm_mouseMoveToTarget_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseMoveToTarget_3 ((this InputRobot) l_rectangle l_x l_y)
  (let (l_point l_message)
    (cl-block jreturn
        (setf l_point (PointHelper.jm_getCenterPoint_1 l_rectangle))
        (jm_mouseMove_2 (JR.lexicalField this 'f_robot) (JR.i32 (+ (slot-value l_point 'f_x) l_x)) (JR.i32 (+ (slot-value l_point 'f_y) l_y)))
        (setf l_message (jm_toString_0 (jm_append_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Moved Mouse To: x: ") (slot-value l_point 'f_x)) " y: ") (slot-value l_point 'f_y)) " in the middle of: ") (jm_toString_1 (StringUtil.jm_getInstance_0) l_rectangle))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_message this "moveMouseToTarget"))))

    
(unless (fboundp 'jm_mouseMove_1) (cl-defgeneric jm_mouseMove_1 (this p1)))
(cl-defmethod jm_mouseMove_1 ((this InputRobot) l_point)
  (let ()
    (cl-block jreturn
        (jm_mouseMove_2 this (slot-value l_point 'f_x) (slot-value l_point 'f_y)))))

    
(JR.defmethod jm_mouseMove_2 ((this InputRobot) l_x l_y)
  (JR.overload (list
    (list (lambda ( l_x l_y) 
  (let (l_message)
    (cl-block jreturn
        (jm_mouseMove_2 (JR.lexicalField this 'f_robot) l_x l_y)
        (setf l_message (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Moved Mouse To: x: ") l_x) " y: ") l_y)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_message this "moveMouse")))) (list "I" "I"))
    (list (lambda ( l_x l_y) 
  (let ()
    (cl-block jreturn
        (jm_mouseMove_2 (JR.lexicalField this 'f_robot) l_x l_y)))) (list "L:Integer" "L:Integer"))) l_x l_y))

    
(unless (fboundp 'jm_mouseMoveToTarget_1) (cl-defgeneric jm_mouseMoveToTarget_1 (this p1)))
(cl-defmethod jm_mouseMoveToTarget_1 ((this InputRobot) l_rectangle)
  (let ()
    (cl-block jreturn
        (jm_mouseMoveToTarget_3 this l_rectangle 0 0))))

    
(unless (fboundp 'jm_createScreenCapture_1) (cl-defgeneric jm_createScreenCapture_1 (this p1)))
(cl-defmethod jm_createScreenCapture_1 ((this InputRobot) l_screenRect)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_createScreenCapture_1 (JR.lexicalField this 'f_robot) l_screenRect)))))

    
(unless (fboundp 'jm_delay_1) (cl-defgeneric jm_delay_1 (this p1)))
(cl-defmethod jm_delay_1 ((this InputRobot) l_ms)
  (let ()
    (cl-block jreturn
        (jm_delay_1 (JR.lexicalField this 'f_robot) l_ms))))

    
(unless (fboundp 'jm_getAutoDelay_0) (cl-defgeneric jm_getAutoDelay_0 (this)))
(cl-defmethod jm_getAutoDelay_0 ((this InputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAutoDelay_0 (JR.lexicalField this 'f_robot))))))

    
(unless (fboundp 'jm_getPixelColor_2) (cl-defgeneric jm_getPixelColor_2 (this p1 p2)))
(cl-defmethod jm_getPixelColor_2 ((this InputRobot) l_x l_y)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getPixelColor_2 (JR.lexicalField this 'f_robot) l_x l_y)))))

    
(unless (fboundp 'jm_isAutoWaitForIdle_0) (cl-defgeneric jm_isAutoWaitForIdle_0 (this)))
(cl-defmethod jm_isAutoWaitForIdle_0 ((this InputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_isAutoWaitForIdle_0 (JR.lexicalField this 'f_robot))))))

    
(unless (fboundp 'jm_keyPress_1) (cl-defgeneric jm_keyPress_1 (this p1)))
(cl-defmethod jm_keyPress_1 ((this InputRobot) l_keycode)
  (let ()
    (cl-block jreturn
        (jm_keyPress_1 (JR.lexicalField this 'f_robot) l_keycode))))

    
(unless (fboundp 'jm_keyRelease_1) (cl-defgeneric jm_keyRelease_1 (this p1)))
(cl-defmethod jm_keyRelease_1 ((this InputRobot) l_keycode)
  (let ()
    (cl-block jreturn
        (jm_keyRelease_1 (JR.lexicalField this 'f_robot) l_keycode))))

    
    
(unless (fboundp 'jm_mousePress_1) (cl-defgeneric jm_mousePress_1 (this p1)))
(cl-defmethod jm_mousePress_1 ((this InputRobot) l_buttons)
  (let ()
    (cl-block jreturn
        (jm_mousePress_1 (JR.lexicalField this 'f_robot) l_buttons))))

    
(unless (fboundp 'jm_mouseRelease_1) (cl-defgeneric jm_mouseRelease_1 (this p1)))
(cl-defmethod jm_mouseRelease_1 ((this InputRobot) l_buttons)
  (let ()
    (cl-block jreturn
        (jm_mouseRelease_1 (JR.lexicalField this 'f_robot) l_buttons))))

    
(unless (fboundp 'jm_mouseWheel_1) (cl-defgeneric jm_mouseWheel_1 (this p1)))
(cl-defmethod jm_mouseWheel_1 ((this InputRobot) l_wheelAmt)
  (let ()
    (cl-block jreturn
        (jm_mouseWheel_1 (JR.lexicalField this 'f_robot) l_wheelAmt))))

    
(unless (fboundp 'jm_setAutoDelay_1) (cl-defgeneric jm_setAutoDelay_1 (this p1)))
(cl-defmethod jm_setAutoDelay_1 ((this InputRobot) l_ms)
  (let ()
    (cl-block jreturn
        (jm_setAutoDelay_1 (JR.lexicalField this 'f_robot) l_ms))))

    
(unless (fboundp 'jm_setAutoWaitForIdle_1) (cl-defgeneric jm_setAutoWaitForIdle_1 (this p1)))
(cl-defmethod jm_setAutoWaitForIdle_1 ((this InputRobot) l_isOn)
  (let ()
    (cl-block jreturn
        (jm_setAutoWaitForIdle_1 (JR.lexicalField this 'f_robot) l_isOn))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this InputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (JR.lexicalField this 'f_robot))))))

    
(unless (fboundp 'jm_waitForIdle_0) (cl-defgeneric jm_waitForIdle_0 (this)))
(cl-defmethod jm_waitForIdle_0 ((this InputRobot))
  (let ()
    (cl-block jreturn
        (jm_waitForIdle_0 (JR.lexicalField this 'f_robot)))))

    
(unless (fboundp 'jm_on_0) (cl-defgeneric jm_on_0 (this)))
(cl-defmethod jm_on_0 ((this InputRobot))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_off_0) (cl-defgeneric jm_off_0 (this)))
(cl-defmethod jm_off_0 ((this InputRobot))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "InputRobot" "InputRobotInterface")


(JR.classPackage "InputRobot" "org.allbinary.input.automation.robot")

