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
;;;; package org.allbinary.animation.compound

(defclass SimultaneousCompoundRotationAnimation (RotationAnimation)
  ((f_animationInterfaceArray :initform nil)))

    
(defun SimultaneousCompoundRotationAnimation.jnew_2 (l_animationInterfaceArray l_animationBehavior)
  (let ((this (make-instance 'SimultaneousCompoundRotationAnimation)))
    (SimultaneousCompoundRotationAnimation.jinit_2 this l_animationInterfaceArray l_animationBehavior)
    this))

(defun SimultaneousCompoundRotationAnimation.jinit_2 (this l_animationInterfaceArray l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RotationAnimation" 3 this (AngleInfo.jm_getInstance_1 (slot-value (AngleFactory.jm_getInstance_0) 'f_QUARTER_TOTAL_ANGLE)) (CircularIndexUtil.jm_createInstance_1 4) l_animationBehavior)
     nil)
        (setf (JR.lexicalField this 'f_animationInterfaceArray) l_animationInterfaceArray)))
  this)

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this SimultaneousCompoundRotationAnimation) l_frameIndex)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_setFrame_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_frameIndex))))))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this SimultaneousCompoundRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this SimultaneousCompoundRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAnimationSize_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this SimultaneousCompoundRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this SimultaneousCompoundRotationAnimation))
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_previousFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index)))))))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this SimultaneousCompoundRotationAnimation))
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_nextFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index)))))))))

    
(unless (fboundp 'jm_previousRotation_0) (cl-defgeneric jm_previousRotation_0 (this)))
(cl-defmethod jm_previousRotation_0 ((this SimultaneousCompoundRotationAnimation))
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_previousRotation_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index)))))))))

    
(unless (fboundp 'jm_nextRotation_0) (cl-defgeneric jm_nextRotation_0 (this)))
(cl-defmethod jm_nextRotation_0 ((this SimultaneousCompoundRotationAnimation))
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_nextRotation_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index)))))))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this SimultaneousCompoundRotationAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this SimultaneousCompoundRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this SimultaneousCompoundRotationAnimation) l_graphics l_x l_y)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_paintXY_3 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_graphics l_x l_y))))))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (cl-defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintThreedXYZ_4 ((this SimultaneousCompoundRotationAnimation) l_graphics l_x l_y l_z)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_paintThreedXYZ_4 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_graphics l_x l_y l_z))))))))

    
(unless (fboundp 'jm_setFrameByDirection_1) (cl-defgeneric jm_setFrameByDirection_1 (this p1)))
(cl-defmethod jm_setFrameByDirection_1 ((this SimultaneousCompoundRotationAnimation) l_direction)
  (if (or (and l_direction (with-no-warnings (cl-next-method-p)) (cl-find-class 'Direction) (not (JR.instanceOf l_direction 'Direction)))) (cl-call-next-method)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_setFrameByDirection_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_direction)))))))))

    
(unless (fboundp 'jm_setFrameToAngle_1) (cl-defgeneric jm_setFrameToAngle_1 (this p1)))
(cl-defmethod jm_setFrameToAngle_1 ((this SimultaneousCompoundRotationAnimation) l_angle)
  (if (or (and l_angle (with-no-warnings (cl-next-method-p)) (cl-find-class 'Angle) (not (JR.instanceOf l_angle 'Angle)))) (cl-call-next-method)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_setFrameToAngle_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_angle)))))))))

    
(unless (fboundp 'jm_adjustFrameToAngle_1) (cl-defgeneric jm_adjustFrameToAngle_1 (this p1)))
(cl-defmethod jm_adjustFrameToAngle_1 ((this SimultaneousCompoundRotationAnimation) l_newAngle)
  (if (or (and l_newAngle (with-no-warnings (cl-next-method-p)) (cl-find-class 'Angle) (not (JR.instanceOf l_newAngle 'Angle)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_adjustFrame_1 this (jm_getValue_0 l_newAngle))))))

    
(unless (fboundp 'jm_adjustFrame_1) (cl-defgeneric jm_adjustFrame_1 (this p1)))
(cl-defmethod jm_adjustFrame_1 ((this SimultaneousCompoundRotationAnimation) l_angle)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_adjustFrame_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_angle))))))))

    
(unless (fboundp 'jm_getAngleInfoP_0) (cl-defgeneric jm_getAngleInfoP_0 (this)))
(cl-defmethod jm_getAngleInfoP_0 ((this SimultaneousCompoundRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAngleInfoP_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_getAnimationInterfaceArray_0) (cl-defgeneric jm_getAnimationInterfaceArray_0 (this)))
(cl-defmethod jm_getAnimationInterfaceArray_0 ((this SimultaneousCompoundRotationAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterfaceArray)))))

    
(unless (fboundp 'jm_setAnimationInterfaceArray_1) (cl-defgeneric jm_setAnimationInterfaceArray_1 (this p1)))
(cl-defmethod jm_setAnimationInterfaceArray_1 ((this SimultaneousCompoundRotationAnimation) l_animationInterfaceArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterfaceArray) l_animationInterfaceArray))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this SimultaneousCompoundRotationAnimation) l_gl)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_set_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_gl))))))))
(JR.inheritStatics "SimultaneousCompoundRotationAnimation" "RotationAnimation")


(JR.classPackage "SimultaneousCompoundRotationAnimation" "org.allbinary.animation.compound")

