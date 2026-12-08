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
;;;; package org.allbinary.animation.image

(defclass ImageArrayAnimation (IndexedAnimation)
  ((f_imageArray :initform nil)
   (f_totalFrames :initform 0)
   (f_circularIndexUtil :initform nil)
   (f_anchor :initform 0)))

    
(defun ImageArrayAnimation.jnew_2 (l_imageArray l_animationBehavior)
  (let ((this (make-instance 'ImageArrayAnimation)))
    (ImageArrayAnimation.jinit_2 this l_imageArray l_animationBehavior)
    this))

(defun ImageArrayAnimation.jinit_2 (this l_imageArray l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior)
    (setf (slot-value this 'f_imageArray) (NullImage.jstatic_NULL_IMAGE_ARRAY))
    
    (setf (slot-value this 'f_circularIndexUtil) (CircularIndexUtil.jstatic_NULL_CIRCULAR_INDEX_UTIL))
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT)) nil)
        (jm_setImageArray_1 this l_imageArray)))
  this)

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this ImageArrayAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 this)))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this ImageArrayAnimation))
  (let ()
    (cl-block jreturn
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this ImageArrayAnimation))
  (let ()
    (cl-block jreturn
        (jm_previous_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this ImageArrayAnimation) l_index)
  (let ()
    (cl-block jreturn
        (jm_setIndex_1 (JR.lexicalField this 'f_circularIndexUtil) l_index))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this ImageArrayAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this ImageArrayAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_totalFrames)))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this ImageArrayAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this ImageArrayAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_getImage_1) (cl-defgeneric jm_getImage_1 (this p1)))
(cl-defmethod jm_getImage_1 ((this ImageArrayAnimation) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_imageArray) l_index)))))

    
(unless (fboundp 'jm_getImageArray_0) (cl-defgeneric jm_getImageArray_0 (this)))
(cl-defmethod jm_getImageArray_0 ((this ImageArrayAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_imageArray)))))

    
(unless (fboundp 'jm_setImageArray_1) (cl-defgeneric jm_setImageArray_1 (this p1)))
(cl-defmethod jm_setImageArray_1 ((this ImageArrayAnimation) l_imageArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_imageArray) l_imageArray)
        (setf (JR.lexicalField this 'f_totalFrames) (length l_imageArray))
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 (JR.lexicalField this 'f_totalFrames))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ImageArrayAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_drawImage_4 l_graphics (aref (JR.lexicalField this 'f_imageArray) (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))) l_x l_y (JR.lexicalField this 'f_anchor)))))
(JR.inheritStatics "ImageArrayAnimation" "IndexedAnimation")


(JR.classPackage "ImageArrayAnimation" "org.allbinary.animation.image")

