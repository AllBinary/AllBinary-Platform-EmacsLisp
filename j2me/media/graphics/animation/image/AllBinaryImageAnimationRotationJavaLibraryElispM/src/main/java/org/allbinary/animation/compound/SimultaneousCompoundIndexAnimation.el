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

(defclass SimultaneousCompoundIndexAnimation (IndexedAnimation)
  ((f_animationInterfaceArray :initform nil)))

    
(defun SimultaneousCompoundIndexAnimation.jnew_2 (l_animationInterfaceArray l_animationBehavior)
  (let ((this (make-instance 'SimultaneousCompoundIndexAnimation)))
    (SimultaneousCompoundIndexAnimation.jinit_2 this l_animationInterfaceArray l_animationBehavior)
    this))

(defun SimultaneousCompoundIndexAnimation.jinit_2 (this l_animationInterfaceArray l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior)
     nil)
        (setf (JR.lexicalField this 'f_animationInterfaceArray) l_animationInterfaceArray)))
  this)

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this SimultaneousCompoundIndexAnimation) l_frameIndex)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_setFrame_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_frameIndex))))))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this SimultaneousCompoundIndexAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this SimultaneousCompoundIndexAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getAnimationSize_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this SimultaneousCompoundIndexAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) 0))))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this SimultaneousCompoundIndexAnimation))
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_previousFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index)))))))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this SimultaneousCompoundIndexAnimation))
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_nextFrame_0 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index)))))))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this SimultaneousCompoundIndexAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this SimultaneousCompoundIndexAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this SimultaneousCompoundIndexAnimation) l_graphics l_x l_y)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_paintXY_3 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_graphics l_x l_y))))))))

    
(unless (fboundp 'jm_paintThreedXYZ_4) (cl-defgeneric jm_paintThreedXYZ_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintThreedXYZ_4 ((this SimultaneousCompoundIndexAnimation) l_graphics l_x l_y l_z)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_paintThreedXYZ_4 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_graphics l_x l_y l_z))))))))

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this SimultaneousCompoundIndexAnimation) l_gl)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index (length (JR.lexicalField this 'f_animationInterfaceArray)))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (jm_set_1 (aref (JR.lexicalField this 'f_animationInterfaceArray) l_index) l_gl))))))))

    
(unless (fboundp 'jm_getAnimationInterfaceArray_0) (cl-defgeneric jm_getAnimationInterfaceArray_0 (this)))
(cl-defmethod jm_getAnimationInterfaceArray_0 ((this SimultaneousCompoundIndexAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_animationInterfaceArray)))))

    
(unless (fboundp 'jm_setAnimationInterfaceArray_1) (cl-defgeneric jm_setAnimationInterfaceArray_1 (this p1)))
(cl-defmethod jm_setAnimationInterfaceArray_1 ((this SimultaneousCompoundIndexAnimation) l_animationInterfaceArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_animationInterfaceArray) l_animationInterfaceArray))))
(JR.inheritStatics "SimultaneousCompoundIndexAnimation" "IndexedAnimation")


(JR.classPackage "SimultaneousCompoundIndexAnimation" "org.allbinary.animation.compound")

