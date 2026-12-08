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
;;;; package org.allbinary.graphics.form

(defclass ItemPaintable (JObject)
  ())

(defun ItemPaintable.jnew_0 ()
  (let ((this (make-instance 'ItemPaintable)))
    (ItemPaintable.jinit_0 this)
    this))

(defun ItemPaintable.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_paint_4) (cl-defgeneric jm_paint_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_paint_4 ((this ItemPaintable) l_graphics l_currentIndex l_x l_y)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ItemPaintable" "org.allbinary.graphics.form")

