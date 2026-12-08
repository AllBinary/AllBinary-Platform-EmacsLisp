;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2003 AllBinary 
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
;;;; package org.allbinary.game.layer.item

(defclass RTSLayerTextAnimation (Animation)
  ((f_image :initform nil)
   (f_text :initform nil)
   (f_myFontProcessor :initform nil)
   (f_fontHeight :initform 0)))

(JR.registerInterfaces (quote RTSLayerTextAnimation) (quote (UpdateMyFontInterface )))

    
(defun RTSLayerTextAnimation.jnew_2 (l_text l_image)
  (let ((this (make-instance 'RTSLayerTextAnimation)))
    (RTSLayerTextAnimation.jinit_2 this l_text l_image)
    this))

(defun RTSLayerTextAnimation.jinit_2 (this l_text l_image)
  (JR.superInit "Animation" 0 this)
    
    
    (setf (slot-value this 'f_myFontProcessor) (UpdateMyFontProcessor.jnew_1 this))
    (setf (slot-value this 'f_fontHeight) 0)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_text) l_text)
        (setf (JR.lexicalField this 'f_image) l_image)))
  this)

    
(unless (fboundp 'jm_updateMeasurement_1) (cl-defgeneric jm_updateMeasurement_1 (this p1)))
(cl-defmethod jm_updateMeasurement_1 ((this RTSLayerTextAnimation) l_graphics)
  (let (l_font)
    (cl-block jreturn
        (setf l_font (jm_getFont_0 l_graphics))
        (setf (JR.lexicalField this 'f_fontHeight) (jm_getHeight_0 l_font))
        (setf (JR.lexicalField this 'f_myFontProcessor) (MyFontProcessor.jm_getInstance_0)))))

    
(unless (fboundp 'jm_paintXY_3) (cl-defgeneric jm_paintXY_3 (this p1 p2 p3)))
(cl-defmethod jm_paintXY_3 ((this RTSLayerTextAnimation) l_graphics l_x l_y)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let (l_adjustedCostY)
    (cl-block jreturn
        (jm_process_1 (JR.lexicalField this 'f_myFontProcessor) l_graphics)
        (JR.superCall (quote Animation) (function jm_paintXY_3) this l_graphics l_x l_y)
        (setf l_adjustedCostY (JR.i32 (- (jm_getHeight_0 (JR.lexicalField this 'f_image)) (JR.lexicalField this 'f_fontHeight))))
        (jm_drawString_4 l_graphics (JR.lexicalField this 'f_text) l_x (JR.i32 (+ l_y l_adjustedCostY)) 0)))))
(JR.inheritStatics "RTSLayerTextAnimation" "Animation")
(JR.inheritStatics "RTSLayerTextAnimation" "UpdateMyFontInterface")


(JR.classPackage "RTSLayerTextAnimation" "org.allbinary.game.layer.item")

