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

(defclass VectorAnimation (IndexedAnimation)
  ((f_currentPoints :initform nil)
   (f_circularIndexUtil :initform nil)))

(JR.registerInterfaces (quote VectorAnimation) (quote (VectorAnimationInterface )))

    
(defun VectorAnimation.jm_createVectorAnimation_3 (l_currentPoints2 l_basicColor l_animationBehavior)
  (let (l_currentPoints l_size l_index)
    (cl-block jreturn
        (setf l_currentPoints (JR.newArray 0 1 (length l_currentPoints2) 2))
        (setf l_size (length l_currentPoints2))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf (aref (aref (aref l_currentPoints 0) l_index) 0) (aref (aref l_currentPoints2 l_index) 0))
            (setf (aref (aref (aref l_currentPoints 0) l_index) 1) (aref (aref l_currentPoints2 l_index) 1)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (VectorAnimation.jnew_3 l_currentPoints l_basicColor l_animationBehavior)))))

    
(defun VectorAnimation.jnew_3 (l_currentPoints l_basicColor l_animationBehavior)
  (let ((this (make-instance 'VectorAnimation)))
    (VectorAnimation.jinit_3 this l_currentPoints l_basicColor l_animationBehavior)
    this))

(defun VectorAnimation.jinit_3 (this l_currentPoints l_basicColor l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior)
    (setf (slot-value this 'f_currentPoints) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_INT_ARRAY_ARRAY_ARRAY))
    (setf (slot-value this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 0)) nil)
        (jm_setPoints_1 this l_currentPoints)
        (jm_setBasicColorP_1 this l_basicColor)))
  this)

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this VectorAnimation) l_basicColor)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (or (null (jm_getBasicColorP_0 this)) (/= (jm_intValue_0 (jm_getBasicColorP_0 this)) (jm_intValue_0 l_basicColor)))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote IndexedAnimation) (function jm_setBasicColorP_1) this l_basicColor)
        (if l_changed
            (progn
            (jm_updateModifiers_0 this))))))

    
(unless (fboundp 'jm_changeBasicColor_1) (cl-defgeneric jm_changeBasicColor_1 (this p1)))
(cl-defmethod jm_changeBasicColor_1 ((this VectorAnimation) l_basicColor)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (or (null (jm_getChangeBasicColor_0 this)) (/= (jm_intValue_0 (jm_getChangeBasicColor_0 this)) (jm_intValue_0 l_basicColor)))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote IndexedAnimation) (function jm_changeBasicColor_1) this l_basicColor)
        (if l_changed
            (progn
            (jm_updateModifiers_0 this))))))

    
(unless (fboundp 'jm_setAlpha_1) (cl-defgeneric jm_setAlpha_1 (this p1)))
(cl-defmethod jm_setAlpha_1 ((this VectorAnimation) l_alpha)
  (let (l_changed)
    (cl-block jreturn
        (setf l_changed nil)
        (if (not (eq (JR.lexicalField this 'f_alphaP) l_alpha))
            (progn
            (setf l_changed t)))
        (JR.superCall (quote IndexedAnimation) (function jm_setAlpha_1) this l_alpha)
        (if l_changed
            (progn
            (jm_updateModifiers_0 this))))))

    
(unless (fboundp 'jm_setScale_2) (cl-defgeneric jm_setScale_2 (this p1 p2)))
(cl-defmethod jm_setScale_2 ((this VectorAnimation) l_scaleX l_scaleY)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_setMaxScale_2) (cl-defgeneric jm_setMaxScale_2 (this p1 p2)))
(cl-defmethod jm_setMaxScale_2 ((this VectorAnimation) l_maxScaleX l_maxScaleY)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_updateModifiers_0) (cl-defgeneric jm_updateModifiers_0 (this)))
(cl-defmethod jm_updateModifiers_0 ((this VectorAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this VectorAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 this)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this VectorAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (length (JR.lexicalField this 'f_currentPoints))))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this VectorAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this VectorAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this VectorAnimation))
  (let ()
    (cl-block jreturn
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this VectorAnimation))
  (let ()
    (cl-block jreturn
        (jm_previous_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_paintVectors_3) (cl-defgeneric jm_paintVectors_3 (this p1 p2 p3)))
(cl-defmethod jm_paintVectors_3 ((this VectorAnimation) l_graphics l_x l_y)
  (let (l_nextPointX l_nextPointY l_nextPoint l_point l_currentPointsFrame l_size l_index)
    (cl-block jreturn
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

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this VectorAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_setBasicColorP_2 (JR.lexicalField this 'f_basicSetColorUtil) l_graphics (JR.lexicalField this 'f_basicColor))
        (jm_paintVectors_3 this l_graphics l_x l_y))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this VectorAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this VectorAnimation) l_index)
  (let ()
    (cl-block jreturn
        (jm_setIndex_1 (JR.lexicalField this 'f_circularIndexUtil) l_index))))

    
(unless (fboundp 'jm_getPoints_1) (cl-defgeneric jm_getPoints_1 (this p1)))
(cl-defmethod jm_getPoints_1 ((this VectorAnimation) l_frame)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_currentPoints) l_frame)))))

    
(unless (fboundp 'jm_setPoints_1) (cl-defgeneric jm_setPoints_1 (this p1)))
(cl-defmethod jm_setPoints_1 ((this VectorAnimation) l_currentPoints)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentPoints) l_currentPoints)
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 (length l_currentPoints))))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this VectorAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.superCall (quote IndexedAnimation) (function jm_getBasicColorP_0) this)))))
(JR.inheritStatics "VectorAnimation" "IndexedAnimation")
(JR.inheritStatics "VectorAnimation" "VectorAnimationInterface")


(JR.classPackage "VectorAnimation" "org.allbinary.animation")

