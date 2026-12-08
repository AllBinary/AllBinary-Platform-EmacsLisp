;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.game.layer.special

(defclass SpecialGameInput (JObject)
  ())

(JR.registerInterfaces (quote SpecialGameInput) (quote (SpecialGameInputInterface )))

(defun SpecialGameInput.jnew_0 ()
  (let ((this (make-instance 'SpecialGameInput)))
    (SpecialGameInput.jinit_0 this)
    this))

(defun SpecialGameInput.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_up_0) (cl-defgeneric jm_up_0 (this)))
(cl-defmethod jm_up_0 ((this SpecialGameInput))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_down_0) (cl-defgeneric jm_down_0 (this)))
(cl-defmethod jm_down_0 ((this SpecialGameInput))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_right_0) (cl-defgeneric jm_right_0 (this)))
(cl-defmethod jm_right_0 ((this SpecialGameInput))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_left_0) (cl-defgeneric jm_left_0 (this)))
(cl-defmethod jm_left_0 ((this SpecialGameInput))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_strafeLeft_0) (cl-defgeneric jm_strafeLeft_0 (this)))
(cl-defmethod jm_strafeLeft_0 ((this SpecialGameInput))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_strafeRight_0) (cl-defgeneric jm_strafeRight_0 (this)))
(cl-defmethod jm_strafeRight_0 ((this SpecialGameInput))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_fire_2) (cl-defgeneric jm_fire_2 (this p1 p2)))
(cl-defmethod jm_fire_2 ((this SpecialGameInput) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_special1_2) (cl-defgeneric jm_special1_2 (this p1 p2)))
(cl-defmethod jm_special1_2 ((this SpecialGameInput) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_special2_2) (cl-defgeneric jm_special2_2 (this p1 p2)))
(cl-defmethod jm_special2_2 ((this SpecialGameInput) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_special3_2) (cl-defgeneric jm_special3_2 (this p1 p2)))
(cl-defmethod jm_special3_2 ((this SpecialGameInput) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_special4_2) (cl-defgeneric jm_special4_2 (this p1 p2)))
(cl-defmethod jm_special4_2 ((this SpecialGameInput) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_special5_2) (cl-defgeneric jm_special5_2 (this p1 p2)))
(cl-defmethod jm_special5_2 ((this SpecialGameInput) l_layerManager l_gameKeyEvent)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paint_1) (cl-defgeneric jm_paint_1 (this p1)))
(cl-defmethod jm_paint_1 ((this SpecialGameInput) l_graphics)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_paintThreed_1) (cl-defgeneric jm_paintThreed_1 (this p1)))
(cl-defmethod jm_paintThreed_1 ((this SpecialGameInput) l_graphics)
  (let ()
    (cl-block jreturn nil)))
(JR.inheritStatics "SpecialGameInput" "SpecialGameInputInterface")


(JR.classPackage "SpecialGameInput" "org.allbinary.game.layer.special")

