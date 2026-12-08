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
;;;; package org.allbinary.input.motion.gesture

(defclass MotionGestureToMotionGestureActionAssociation (JObject)
  ((f_list :initform nil)
   (f_motionGestureAction :initform nil)))

    
(defun MotionGestureToMotionGestureActionAssociation.jnew_2 (l_list l_commandAction)
  (let ((this (make-instance 'MotionGestureToMotionGestureActionAssociation)))
    (MotionGestureToMotionGestureActionAssociation.jinit_2 this l_list l_commandAction)
    this))

(defun MotionGestureToMotionGestureActionAssociation.jinit_2 (this l_list l_commandAction)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_list) l_list)
        (setf (JR.lexicalField this 'f_motionGestureAction) l_commandAction)))
  this)

    
(unless (fboundp 'jm_getMotionGesture_0) (cl-defgeneric jm_getMotionGesture_0 (this)))
(cl-defmethod jm_getMotionGesture_0 ((this MotionGestureToMotionGestureActionAssociation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_list)))))

    
(unless (fboundp 'jm_setMotionGestures_1) (cl-defgeneric jm_setMotionGestures_1 (this p1)))
(cl-defmethod jm_setMotionGestures_1 ((this MotionGestureToMotionGestureActionAssociation) l_list)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_list) l_list))))

    
(unless (fboundp 'jm_getCommandAction_0) (cl-defgeneric jm_getCommandAction_0 (this)))
(cl-defmethod jm_getCommandAction_0 ((this MotionGestureToMotionGestureActionAssociation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_motionGestureAction)))))

    
(unless (fboundp 'jm_setMotionGestureAction_1) (cl-defgeneric jm_setMotionGestureAction_1 (this p1)))
(cl-defmethod jm_setMotionGestureAction_1 ((this MotionGestureToMotionGestureActionAssociation) l_commandAction)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_motionGestureAction) l_commandAction))))

    
(unless (fboundp 'jm_isMotionGestureArrayEquals_1) (cl-defgeneric jm_isMotionGestureArrayEquals_1 (this p1)))
(cl-defmethod jm_isMotionGestureArrayEquals_1 ((this MotionGestureToMotionGestureActionAssociation) l_aList)
  (let (l_size l_i)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_aList))
        (if (/= (jm_size_0 (JR.lexicalField this 'f_list)) l_size)
            (progn
            (cl-return-from jreturn nil)))
        (progn
            (setf l_i (JR.i32 (- l_size 1)))
            (cl-block jbreak (while (>= l_i 0)
                (cl-block jcontinue
            (if (not (eq (aref (slot-value l_aList 'f_objectArray) l_i) (aref (slot-value (JR.lexicalField this 'f_list) 'f_objectArray) l_i)))
                (progn
                (cl-return-from jreturn nil))))
                (setf l_i (JR.i32 (- l_i 1))))))
        (cl-return-from jreturn t))))


(JR.classPackage "MotionGestureToMotionGestureActionAssociation" "org.allbinary.input.motion.gesture")

