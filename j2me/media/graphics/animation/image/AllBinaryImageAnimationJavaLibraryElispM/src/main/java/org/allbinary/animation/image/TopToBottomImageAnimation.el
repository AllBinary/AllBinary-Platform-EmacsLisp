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

(defclass TopToBottomImageAnimation (ImageSegmentAnimation)
  ((f_currentHeight :initform 0)
   (f_anchor :initform 0)))

    
(defun TopToBottomImageAnimation.jnew_3 (l_image l_sequenceArray l_animationBehavior)
  (let ((this (make-instance 'TopToBottomImageAnimation)))
    (TopToBottomImageAnimation.jinit_3 this l_image l_sequenceArray l_animationBehavior)
    this))

(defun TopToBottomImageAnimation.jinit_3 (this l_image l_sequenceArray l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "ImageSegmentAnimation" 3 this l_image l_sequenceArray l_animationBehavior)
    
    (setf (slot-value this 'f_anchor) (Anchor.jstatic_TOP_LEFT)) nil)
        (setf (JR.lexicalField this 'f_currentHeight) 0)
        (if (eq (aref (jm_getSequence_0 this) 0) (JR.i32 (- 1)))
            (progn
            (jm_setFrame_1 this (JR.i32 (- (jm_getSize_0 this) 1)))))))
  this)

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this TopToBottomImageAnimation))
  (let ()
    (cl-block jreturn
        (if (eq (aref (jm_getSequence_0 this) 0) (JR.i32 (- 1)))
            (progn
            (JR.superCall (quote ImageSegmentAnimation) (function jm_previousFrame_0) this))
            (progn
            (JR.superCall (quote ImageSegmentAnimation) (function jm_nextFrame_0) this)))
        (jm_update_0 this))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this TopToBottomImageAnimation))
  (let ()
    (cl-block jreturn
        (if (eq (aref (jm_getSequence_0 this) 0) (JR.i32 (- 1)))
            (progn
            (JR.superCall (quote ImageSegmentAnimation) (function jm_nextFrame_0) this))
            (progn
            (JR.superCall (quote ImageSegmentAnimation) (function jm_previousFrame_0) this)))
        (jm_update_0 this))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this TopToBottomImageAnimation) l_index)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote ImageSegmentAnimation) (function jm_setFrame_1) this l_index)
        (jm_update_0 this))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this TopToBottomImageAnimation))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_currentHeight) (JR.idiv (JR.i32 (* (jm_getDrawHeight_0 this) (jm_getFrame_0 this))) (jm_getSize_0 this))))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this TopToBottomImageAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_drawRegion_9 l_graphics (jm_getImage_0 this) (jm_getStartX_0 this) (jm_getStartY_0 this) (jm_getDrawWidth_0 this) (JR.lexicalField this 'f_currentHeight) (Sprite.jstatic_TRANS_NONE) l_x l_y (JR.lexicalField this 'f_anchor))))))
(JR.inheritStatics "TopToBottomImageAnimation" "ImageSegmentAnimation")


(JR.classPackage "TopToBottomImageAnimation" "org.allbinary.animation.image")

