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
;;;; package org.allbinary.game.layer.hud.basic

(defclass ImageHealthGraphic (HealthGraphic)
  ((f_image :initform nil)))

    
(defun ImageHealthGraphic.jnew_4 (l_animationInterface l_healthInterface l_location l_direction)
  (let ((this (make-instance 'ImageHealthGraphic)))
    (ImageHealthGraphic.jinit_4 this l_animationInterface l_healthInterface l_location l_direction)
    this))

(defun ImageHealthGraphic.jinit_4 (this l_animationInterface l_healthInterface l_location l_direction)
  (let (l_imageCacheFactory l_numOfHealth l_index)
    (cl-block jreturn
        (progn (JR.superInit "HealthGraphic" 4 this l_animationInterface l_healthInterface l_location l_direction)
     nil)
        (setf (JR.lexicalField this 'f_image) (JR.newArray nil (jm_getMaxHealth_0 (JR.lexicalField this 'f_healthInterface))))
        (setf l_imageCacheFactory (ImageCacheFactory.jm_getInstance_0))
        (progn
            (setf l_numOfHealth 0)
            (cl-block jbreak (while (<= l_numOfHealth (JR.lexicalField this 'f_max))
                (cl-block jcontinue
            (setf (aref (JR.lexicalField this 'f_image) l_numOfHealth) (jm_get_3 l_imageCacheFactory this (JR.i32 (+ l_numOfHealth (JR.i32 (* 1 10)))) 10)))
                (setf l_numOfHealth (JR.i32 (+ l_numOfHealth 1))))))
        (progn
            (setf l_numOfHealth 0)
            (cl-block jbreak (while (<= l_numOfHealth (JR.lexicalField this 'f_max))
                (cl-block jcontinue
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_numOfHealth)
                    (cl-block jcontinue
                (jm_paint_3 (JR.lexicalField this 'f_animationInterface) (jm_getGraphics_0 (aref (JR.lexicalField this 'f_image) l_numOfHealth)) (JR.i32 (* l_numOfHealth 10)) 0))
                    (setf l_index (JR.i32 (+ l_index 1)))))))
                (setf l_numOfHealth (JR.i32 (+ l_numOfHealth 1))))))))
  this)

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this ImageHealthGraphic) l_graphics)
  (let ()
    (cl-block jreturn
        (jm_drawImage_4 l_graphics (aref (JR.lexicalField this 'f_image) (JR.lexicalField this 'f_max)) (JR.lexicalField this 'f_x) (JR.lexicalField this 'f_y) (Anchor.jstatic_TOP_LEFT)))))
(JR.inheritStatics "ImageHealthGraphic" "HealthGraphic")


(JR.classPackage "ImageHealthGraphic" "org.allbinary.game.layer.hud.basic")

