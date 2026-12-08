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
;;;; package org.allbinary.animation

(defclass VectorBaseRotationAnimation (RotationAnimation)
  ((f_currentPoints :initform nil)))

(JR.registerInterfaces (quote VectorBaseRotationAnimation) (quote (VectorAnimationInterface )))

    
(defun VectorBaseRotationAnimation.jnew_4 (l_angleInfo l_currentPoints l_basicColor l_animationBehavior)
  (let ((this (make-instance 'VectorBaseRotationAnimation)))
    (VectorBaseRotationAnimation.jinit_4 this l_angleInfo l_currentPoints l_basicColor l_animationBehavior)
    this))

(defun VectorBaseRotationAnimation.jinit_4 (this l_angleInfo l_currentPoints l_basicColor l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RotationAnimation" 3 this l_angleInfo (CircularIndexUtil.jm_createInstance_1 (JR.idiv 360 (JR.i32 (jm_getAngleIncrement_0 (jm_getAngleIncrementInfo_0 l_angleInfo))))) l_animationBehavior)
    (setf (slot-value this 'f_currentPoints) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY_ARRAY_ARRAY)) nil)
        (jm_setPoints_1 this l_currentPoints)
        (jm_setBasicColorP_1 this l_basicColor)))
  this)

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this VectorBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 this)))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this VectorBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this VectorBaseRotationAnimation) l_index)
  (let ()
    (cl-block jreturn
        (jm_setIndex_1 (JR.lexicalField this 'f_circularIndexUtil) l_index))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this VectorBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this VectorBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (jm_previous_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this VectorBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (length (JR.lexicalField this 'f_currentPoints))))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this VectorBaseRotationAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this VectorBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this VectorBaseRotationAnimation) l_graphics l_x l_y)
  (let (l_nextPointX l_nextPointY l_nextPoint l_point l_currentPointsFrame l_size l_index)
    (cl-block jreturn
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (JR.lexicalField this 'f_basicColor))
        (condition-case jcaught (progn
            (setf l_nextPointX 0)
            (setf l_nextPointY 0)
            (setf l_nextPoint nil)
            (setf l_point nil)
            (setf l_currentPointsFrame (aref (JR.lexicalField this 'f_currentPoints) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))
            (setf l_size (length l_currentPointsFrame))
            (setf l_index (JR.i32 (- l_size 2)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                    (cl-block jcontinue
                (setf l_nextPoint (aref l_currentPointsFrame l_index))
                (setf l_point (aref l_currentPointsFrame (JR.i32 (+ l_index 1))))
                (setf l_nextPointX (aref l_nextPoint 0))
                (setf l_nextPointY (aref l_nextPoint 1))
                (if (/= l_nextPointX 1000)
                    (progn
                    (jm_drawLine_4 l_graphics (JR.i32 (+ (aref l_point 0) l_x)) (JR.i32 (+ (aref l_point 1) l_y)) (JR.i32 (+ l_nextPointX l_x)) (JR.i32 (+ l_nextPointY l_y))))
                    (progn
                    (setf l_index (JR.i32 (- l_index 1))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "paintVectors" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getPoints_1) (cl-defgeneric jm_getPoints_1 (this p1)))
(cl-defmethod jm_getPoints_1 ((this VectorBaseRotationAnimation) l_frame)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_currentPoints) l_frame)))))

    
(unless (fboundp 'jm_setPoints_1) (cl-defgeneric jm_setPoints_1 (this p1)))
(cl-defmethod jm_setPoints_1 ((this VectorBaseRotationAnimation) l_currentPoints)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentPoints) l_currentPoints)
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 (length (JR.lexicalField this 'f_currentPoints)))))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this VectorBaseRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote RotationAnimation) (function jm_getBasicColorP_0) this)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this VectorBaseRotationAnimation) l_basicColor)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote RotationAnimation) (function jm_setBasicColorP_1) this l_basicColor))))
(JR.inheritStatics "VectorBaseRotationAnimation" "RotationAnimation")
(JR.inheritStatics "VectorBaseRotationAnimation" "VectorAnimationInterface")


(JR.classPackage "VectorBaseRotationAnimation" "org.allbinary.animation")

