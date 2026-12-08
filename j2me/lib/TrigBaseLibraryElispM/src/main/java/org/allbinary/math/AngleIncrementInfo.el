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
;;;; package org.allbinary.math

(defclass AngleIncrementInfo (JObject)
  ((f_angleIncrement :initform 0)
   (f_DOWN_FRAME :initform nil)
   (f_UP_FRAME :initform nil)
   (f_LEFT_FRAME :initform nil)
   (f_RIGHT_FRAME :initform nil)
   (f_frameUtil :initform nil)))

(defvar AngleIncrementInfo.jcell_INCREMENT :jnone)
(defun AngleIncrementInfo.jstatic_INCREMENT ()
  (when (eq AngleIncrementInfo.jcell_INCREMENT :jnone) (setq AngleIncrementInfo.jcell_INCREMENT nil) (setq AngleIncrementInfo.jcell_INCREMENT "Inc: "))
  AngleIncrementInfo.jcell_INCREMENT)
(defun AngleIncrementInfo.jset_INCREMENT (value) (setq AngleIncrementInfo.jcell_INCREMENT value))
(gv-define-simple-setter AngleIncrementInfo.jstatic_INCREMENT AngleIncrementInfo.jset_INCREMENT)

    
(defun AngleIncrementInfo.jnew_1 (l_angleIncrement)
  (let ((this (make-instance 'AngleIncrementInfo)))
    (AngleIncrementInfo.jinit_1 this l_angleIncrement)
    this))

(defun AngleIncrementInfo.jinit_1 (this l_angleIncrement)
    
    
    
    
    
    (setf (slot-value this 'f_frameUtil) (FrameUtil.jm_getInstance_0))
  (let (l_angleFactory l_smallIntegerSingletonFactory)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_angleIncrement) l_angleIncrement)
        (setf l_angleFactory (AngleFactory.jm_getInstance_0))
        (setf l_smallIntegerSingletonFactory (SmallIntegerSingletonFactory.jm_getInstance_0))
        (setf (JR.lexicalField this 'f_DOWN_FRAME) (jm_getAt_1 l_smallIntegerSingletonFactory (JR.idiv (jm_getValue_0 (slot-value l_angleFactory 'f_DOWN)) (JR.lexicalField this 'f_angleIncrement))))
        (setf (JR.lexicalField this 'f_UP_FRAME) (jm_getAt_1 l_smallIntegerSingletonFactory (JR.i32 (jm_getValue_0 (slot-value l_angleFactory 'f_UP)))))
        (setf (JR.lexicalField this 'f_LEFT_FRAME) (jm_getAt_1 l_smallIntegerSingletonFactory (JR.idiv (jm_getValue_0 (slot-value l_angleFactory 'f_LEFT)) (JR.lexicalField this 'f_angleIncrement))))
        (setf (JR.lexicalField this 'f_RIGHT_FRAME) (jm_getAt_1 l_smallIntegerSingletonFactory (JR.idiv (jm_getValue_0 (slot-value l_angleFactory 'f_RIGHT)) (JR.lexicalField this 'f_angleIncrement))))))
  this)

    
(unless (fboundp 'jm_getFrameAngle_1) (cl-defgeneric jm_getFrameAngle_1 (this p1)))
(cl-defmethod jm_getFrameAngle_1 ((this AngleIncrementInfo) l_frame)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFrameAngle_2 (JR.lexicalField this 'f_frameUtil) l_frame (JR.i32 (JR.lexicalField this 'f_angleIncrement)))))))

    
(unless (fboundp 'jm_getAngleIncrement_0) (cl-defgeneric jm_getAngleIncrement_0 (this)))
(cl-defmethod jm_getAngleIncrement_0 ((this AngleIncrementInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_angleIncrement)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AngleIncrementInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_appendshort_1 (jm_append_1 (StringMaker.jnew_0) (AngleIncrementInfo.jstatic_INCREMENT)) (JR.lexicalField this 'f_angleIncrement)))))))

    
(unless (fboundp 'jm_getClosestGeneralDirection_1) (cl-defgeneric jm_getClosestGeneralDirection_1 (this p1)))
(cl-defmethod jm_getClosestGeneralDirection_1 ((this AngleIncrementInfo) l_angle)
  (let (l_closestDirection)
    (cl-block jreturn
        (setf l_closestDirection (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 360))
        (if (< (JR.i32 (- (jm_intValue_0 (JR.lexicalField this 'f_UP_FRAME)) (JR.i32 l_angle))) (JR.i32 (- (jm_intValue_0 l_closestDirection) (JR.i32 l_angle))))
            (progn
            (setf l_closestDirection (JR.lexicalField this 'f_UP_FRAME))))
        (if (< (JR.i32 (- (jm_intValue_0 (JR.lexicalField this 'f_DOWN_FRAME)) (JR.i32 l_angle))) (JR.i32 (- (jm_intValue_0 l_closestDirection) (JR.i32 l_angle))))
            (progn
            (setf l_closestDirection (JR.lexicalField this 'f_DOWN_FRAME))))
        (if (< (JR.i32 (- (jm_intValue_0 (JR.lexicalField this 'f_LEFT_FRAME)) (JR.i32 l_angle))) (JR.i32 (- (jm_intValue_0 l_closestDirection) (JR.i32 l_angle))))
            (progn
            (setf l_closestDirection (JR.lexicalField this 'f_LEFT_FRAME))))
        (if (< (JR.i32 (- (jm_intValue_0 (JR.lexicalField this 'f_RIGHT_FRAME)) (JR.i32 l_angle))) (JR.i32 (- (jm_intValue_0 l_closestDirection) (JR.i32 l_angle))))
            (progn
            (setf l_closestDirection (JR.lexicalField this 'f_RIGHT_FRAME))))
        (cl-return-from jreturn (jm_intValue_0 l_closestDirection)))))


(JR.classPackage "AngleIncrementInfo" "org.allbinary.math")

