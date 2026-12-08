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
;;;; package org.allbinary.input.automation

(defclass AbstractInputRobot (JObject)
  ((f_logUtil :initform nil)
   (f_helpSet :initform nil)))

    
(defun AbstractInputRobot.jnew_1 (l_helpSet)
  (let ((this (make-instance 'AbstractInputRobot)))
    (AbstractInputRobot.jinit_1 this l_helpSet)
    this))

(defun AbstractInputRobot.jinit_1 (this l_helpSet)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_setHelpSet_1 this l_helpSet)))
  this)

    
(unless (fboundp 'jm_getHelpSet_0) (cl-defgeneric jm_getHelpSet_0 (this)))
(cl-defmethod jm_getHelpSet_0 ((this AbstractInputRobot))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_helpSet)))))

    
(unless (fboundp 'jm_mouseMove_1) (cl-defgeneric jm_mouseMove_1 (this p1)))
(cl-defmethod jm_mouseMove_1 ((this AbstractInputRobot) l_point)
  (let ()
    (cl-block jreturn
        (jm_mouseMove_2 this (slot-value l_point 'f_x) (slot-value l_point 'f_y))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat "Moved Mouse To: x: " (JR.str (slot-value l_point 'f_x))) " y: ") (JR.str (slot-value l_point 'f_y))) this "moveMouse"))))

    
(unless (fboundp 'jm_mouseMoveToTarget_3) (cl-defgeneric jm_mouseMoveToTarget_3 (this p1 p2 p3)))
(cl-defmethod jm_mouseMoveToTarget_3 ((this AbstractInputRobot) l_rectangle l_x l_y)
  (let (l_point)
    (cl-block jreturn
        (setf l_point (PointHelper.jm_getCenterPoint_1 l_rectangle))
        (jm_mouseMove_2 this (JR.i32 (+ (slot-value l_point 'f_x) l_x)) (JR.i32 (+ (slot-value l_point 'f_y) l_y)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat "Moved Mouse To: x: " (JR.str (slot-value l_point 'f_x))) " y: ") (JR.str (slot-value l_point 'f_y))) " in the middle of: ") (JR.str l_rectangle)) this "moveMouseToTarget"))))

    
(unless (fboundp 'jm_mouseMoveToTarget_1) (cl-defgeneric jm_mouseMoveToTarget_1 (this p1)))
(cl-defmethod jm_mouseMoveToTarget_1 ((this AbstractInputRobot) l_rectangle)
  (let ()
    (cl-block jreturn
        (jm_mouseMoveToTarget_3 this l_rectangle 0 0))))

    
(unless (fboundp 'jm_mouseMove_2) (cl-defgeneric jm_mouseMove_2 (this p1 p2)))
(cl-defmethod jm_mouseMove_2 ((this AbstractInputRobot) l_x l_y)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_setHelpSet_1) (cl-defgeneric jm_setHelpSet_1 (this p1)))
(cl-defmethod jm_setHelpSet_1 ((this AbstractInputRobot) l_helpSet)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_helpSet) l_helpSet))))


(JR.classPackage "AbstractInputRobot" "org.allbinary.input.automation")

