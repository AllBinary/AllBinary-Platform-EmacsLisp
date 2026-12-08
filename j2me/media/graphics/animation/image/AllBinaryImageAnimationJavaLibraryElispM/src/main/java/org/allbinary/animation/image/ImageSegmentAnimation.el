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

(defclass ImageSegmentAnimation (ImageAnimation)
  ((f_startX :initform 0)
   (f_startY :initform 0)
   (f_drawWidth :initform 0)
   (f_drawHeight :initform 0)
   (f_circularIndexUtil :initform nil)
   (f_sequenceArray :initform nil)))

    
(defun ImageSegmentAnimation.jnew_3 (l_image l_sequenceArray l_animationBehavior)
  (let ((this (make-instance 'ImageSegmentAnimation)))
    (ImageSegmentAnimation.jinit_3 this l_image l_sequenceArray l_animationBehavior)
    this))

(defun ImageSegmentAnimation.jinit_3 (this l_image l_sequenceArray l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageAnimation" 2 this l_image l_animationBehavior)
    
    
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_startX) 0)
        (setf (JR.lexicalField this 'f_startY) 0)
        (setf (JR.lexicalField this 'f_drawWidth) (jm_getWidth_0 (jm_getImage_0 this)))
        (setf (JR.lexicalField this 'f_drawHeight) (jm_getHeight_0 (jm_getImage_0 this)))
        (setf (JR.lexicalField this 'f_circularIndexUtil) (CircularIndexUtil.jm_createInstance_1 (JR.lexicalField this 'f_drawHeight)))
        (setf (JR.lexicalField this 'f_sequenceArray) l_sequenceArray)))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this ImageSegmentAnimation))
  (let ()
    (cl-block jreturn
        (jm_next_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this ImageSegmentAnimation))
  (let ()
    (cl-block jreturn
        (jm_previous_0 (JR.lexicalField this 'f_circularIndexUtil)))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this ImageSegmentAnimation) l_index)
  (let ()
    (cl-block jreturn
        (jm_setIndex_1 (JR.lexicalField this 'f_circularIndexUtil) l_index))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this ImageSegmentAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getIndex_0 (JR.lexicalField this 'f_circularIndexUtil))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this ImageSegmentAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 (JR.lexicalField this 'f_circularIndexUtil))))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this ImageSegmentAnimation) l_sequenceArray)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_sequenceArray) l_sequenceArray))))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this ImageSegmentAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_sequenceArray)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this ImageSegmentAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn nil))))

    
(unless (fboundp 'jm_getStartX_0) (cl-defgeneric jm_getStartX_0 (this)))
(cl-defmethod jm_getStartX_0 ((this ImageSegmentAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startX)))))

    
(unless (fboundp 'jm_setStartX_1) (cl-defgeneric jm_setStartX_1 (this p1)))
(cl-defmethod jm_setStartX_1 ((this ImageSegmentAnimation) l_startX)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startX) l_startX))))

    
(unless (fboundp 'jm_getStartY_0) (cl-defgeneric jm_getStartY_0 (this)))
(cl-defmethod jm_getStartY_0 ((this ImageSegmentAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_startY)))))

    
(unless (fboundp 'jm_setStartY_1) (cl-defgeneric jm_setStartY_1 (this p1)))
(cl-defmethod jm_setStartY_1 ((this ImageSegmentAnimation) l_startY)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_startY) l_startY))))

    
(unless (fboundp 'jm_getDrawWidth_0) (cl-defgeneric jm_getDrawWidth_0 (this)))
(cl-defmethod jm_getDrawWidth_0 ((this ImageSegmentAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_drawWidth)))))

    
(unless (fboundp 'jm_setDrawWidth_1) (cl-defgeneric jm_setDrawWidth_1 (this p1)))
(cl-defmethod jm_setDrawWidth_1 ((this ImageSegmentAnimation) l_drawWidth)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_drawWidth) l_drawWidth))))

    
(unless (fboundp 'jm_getDrawHeight_0) (cl-defgeneric jm_getDrawHeight_0 (this)))
(cl-defmethod jm_getDrawHeight_0 ((this ImageSegmentAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_drawHeight)))))

    
(unless (fboundp 'jm_setDrawHeight_1) (cl-defgeneric jm_setDrawHeight_1 (this p1)))
(cl-defmethod jm_setDrawHeight_1 ((this ImageSegmentAnimation) l_drawHeight)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_drawHeight) l_drawHeight))))
(JR.inheritStatics "ImageSegmentAnimation" "ImageAnimation")


(JR.classPackage "ImageSegmentAnimation" "org.allbinary.animation.image")

