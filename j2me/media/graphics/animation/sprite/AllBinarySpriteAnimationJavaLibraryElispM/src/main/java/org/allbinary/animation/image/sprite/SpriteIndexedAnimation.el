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
;;;; package org.allbinary.animation.image.sprite

(defclass SpriteIndexedAnimation (IndexedAnimation)
  ((f_sprite :initform nil)
   (f_image :initform nil)
   (f_basicColorArray :initform nil)))

(JR.registerInterfaces (quote SpriteIndexedAnimation) (quote (ColorCompositeInterface )))

    
(defun SpriteIndexedAnimation.jnew_4 (l_sprite l_image l_basicColorArray l_animationBehavior)
  (let ((this (make-instance 'SpriteIndexedAnimation)))
    (SpriteIndexedAnimation.jinit_4 this l_sprite l_image l_basicColorArray l_animationBehavior)
    this))

(defun SpriteIndexedAnimation.jinit_4 (this l_sprite l_image l_basicColorArray l_animationBehavior)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IndexedAnimation" 1 this l_animationBehavior)
    
    
     nil)
        (setf (JR.lexicalField this 'f_sprite) l_sprite)
        (setf (JR.lexicalField this 'f_image) l_image)
        (setf (JR.lexicalField this 'f_basicColorArray) l_basicColorArray)
        (if (and (/= (length (JR.lexicalField this 'f_basicColorArray)) 0) (/= (jm_getSize_0 this) (length (JR.lexicalField this 'f_basicColorArray))))
            (progn
            (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_appendint_1 (jm_append_1 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) (slot-value (CommonLabels.jm_getInstance_0) 'f_TOTAL_LABEL)) (jm_getSize_0 this)) "!=") (length (JR.lexicalField this 'f_basicColorArray))))))))))
  this)

    
(unless (fboundp 'jm_getAnimationSize_0) (cl-defgeneric jm_getAnimationSize_0 (this)))
(cl-defmethod jm_getAnimationSize_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 this)))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this SpriteIndexedAnimation) l_basicColor)
  (let (l_index)
    (cl-block jreturn
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index (length (JR.lexicalField this 'f_basicColorArray)))
                (cl-block jcontinue
            (if (eq l_basicColor (aref (JR.lexicalField this 'f_basicColorArray) l_index))
                (progn
                (jm_setFrame_1 this l_index)
                (cl-return-from jbreak))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (if (< (length (JR.lexicalField this 'f_basicColorArray)) (jm_getFrame_0 this))
            (progn
            (cl-return-from jreturn (aref (JR.lexicalField this 'f_basicColorArray) (jm_getFrame_0 this))))
            (progn
            (cl-return-from jreturn (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))))))

    
(unless (fboundp 'jm_paintFrame_4) (cl-defgeneric jm_paintFrame_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paintFrame_4 ((this SpriteIndexedAnimation) l_graphics l_frame l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 this l_frame)
        (jm_setPosition_2 (JR.lexicalField this 'f_sprite) l_x l_y)
        (jm_paint_1 (JR.lexicalField this 'f_sprite) l_graphics))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this SpriteIndexedAnimation) l_graphics l_x l_y)
  (let ()
    (cl-block jreturn
        (jm_setPosition_2 (JR.lexicalField this 'f_sprite) l_x l_y)
        (jm_paint_1 (JR.lexicalField this 'f_sprite) l_graphics))))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this SpriteIndexedAnimation) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_paint_1 (JR.lexicalField this 'f_sprite) l_graphics))))

    
(unless (fboundp 'jm_nextFrame_0) (cl-defgeneric jm_nextFrame_0 (this)))
(cl-defmethod jm_nextFrame_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (jm_nextFrame_0 (JR.lexicalField this 'f_sprite)))))

    
(unless (fboundp 'jm_previousFrame_0) (cl-defgeneric jm_previousFrame_0 (this)))
(cl-defmethod jm_previousFrame_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (jm_prevFrame_0 (JR.lexicalField this 'f_sprite)))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getRawFrameCount_0 (JR.lexicalField this 'f_sprite))))))

    
(unless (fboundp 'jm_setFrame_1) (cl-defgeneric jm_setFrame_1 (this p1)))
(cl-defmethod jm_setFrame_1 ((this SpriteIndexedAnimation) l_frame)
  (let ()
    (cl-block jreturn
        (jm_setFrame_1 (JR.lexicalField this 'f_sprite) l_frame))))

    
(unless (fboundp 'jm_getFrame_0) (cl-defgeneric jm_getFrame_0 (this)))
(cl-defmethod jm_getFrame_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFrame_0 (JR.lexicalField this 'f_sprite))))))

    
(unless (fboundp 'jm_isLastFrame_0) (cl-defgeneric jm_isLastFrame_0 (this)))
(cl-defmethod jm_isLastFrame_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (if (eq (jm_getFrame_0 (JR.lexicalField this 'f_sprite)) (JR.i32 (- (jm_getSize_0 this) 1)))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_getLastFrame_0) (cl-defgeneric jm_getLastFrame_0 (this)))
(cl-defmethod jm_getLastFrame_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getSize_0 this)))))

    
(unless (fboundp 'jm_setSequence_1) (cl-defgeneric jm_setSequence_1 (this p1)))
(cl-defmethod jm_setSequence_1 ((this SpriteIndexedAnimation) l_sequence)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_getSequence_0) (cl-defgeneric jm_getSequence_0 (this)))
(cl-defmethod jm_getSequence_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PrimitiveIntUtil.jm_getArrayInstance_0)))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_finalize_0) (cl-defgeneric jm_finalize_0 (this)))
(cl-defmethod jm_finalize_0 ((this SpriteIndexedAnimation))
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "SpriteIndexedAnimation" "IndexedAnimation")
(JR.inheritStatics "SpriteIndexedAnimation" "ColorCompositeInterface")


(JR.classPackage "SpriteIndexedAnimation" "org.allbinary.animation.image.sprite")

