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
;;;; package org.allbinary.game.input

(defclass CompleteMotionGestureInputEvent (AllBinaryEventObject)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_motionGestureInput :initform nil)))

(JR.registerInterfaces (quote CompleteMotionGestureInputEvent) (quote (CompleteMotionGestureInputInterface )))

    
(defun CompleteMotionGestureInputEvent.jnew_2 (l_name l_motionGestureInput)
  (let ((this (make-instance 'CompleteMotionGestureInputEvent)))
    (CompleteMotionGestureInputEvent.jinit_2 this l_name l_motionGestureInput)
    this))

(defun CompleteMotionGestureInputEvent.jinit_2 (this l_name l_motionGestureInput)
  (let (l_commonStrings)
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_motionGestureInput)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_name) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_motionGestureInput) (slot-value (TouchMotionGestureFactory.jm_getInstance_0) 'f_NO_MOTION)) nil)
        (jm_setName_1 this l_name)
        (condition-case jcaught (progn
            (jm_setMotionGestureInput_1 this l_motionGestureInput)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "InputToGameKeyEventAction" l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_setName_1) (cl-defgeneric jm_setName_1 (this p1)))
(cl-defmethod jm_setName_1 ((this CompleteMotionGestureInputEvent) l_name)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_name) l_name))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this CompleteMotionGestureInputEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_name)))))

    
(unless (fboundp 'jm_setMotionGestureInput_1) (cl-defgeneric jm_setMotionGestureInput_1 (this p1)))
(cl-defmethod jm_setMotionGestureInput_1 ((this CompleteMotionGestureInputEvent) l_motionGestureInput)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionGestureInput) l_motionGestureInput))))

    
(unless (fboundp 'jm_getMotionGestureInput_0) (cl-defgeneric jm_getMotionGestureInput_0 (this)))
(cl-defmethod jm_getMotionGestureInput_0 ((this CompleteMotionGestureInputEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionGestureInput)))))
(JR.inheritStatics "CompleteMotionGestureInputEvent" "AllBinaryEventObject")
(JR.inheritStatics "CompleteMotionGestureInputEvent" "CompleteMotionGestureInputInterface")


(JR.classPackage "CompleteMotionGestureInputEvent" "org.allbinary.game.input")

