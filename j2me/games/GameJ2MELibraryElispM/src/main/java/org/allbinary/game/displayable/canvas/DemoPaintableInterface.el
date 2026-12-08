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
;;;; package org.allbinary.game.displayable.canvas

(defclass DemoPaintableInterface (JObject)
  ())

(defun DemoPaintableInterface.jnew_0 ()
  (let ((this (make-instance 'DemoPaintableInterface)))
    (DemoPaintableInterface.jinit_0 this)
    this))

(defun DemoPaintableInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_showGamePaintable_0) (cl-defgeneric jm_showGamePaintable_0 (this)))
(cl-defmethod jm_showGamePaintable_0 ((this DemoPaintableInterface))
  (JR.throw (JR.newException "AbstractMethodError" "showGamePaintable")))


(JR.classPackage "DemoPaintableInterface" "org.allbinary.game.displayable.canvas")

