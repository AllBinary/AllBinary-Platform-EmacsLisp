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
;;;; package org.allbinary.input

;TouchJ2MENone
(defclass TouchJ2ME (JObject)
  ())

    
(defun TouchJ2ME.jnew_0 ()
  (let ((this (make-instance 'TouchJ2ME)))
    (TouchJ2ME.jinit_0 this)
    this))

(defun TouchJ2ME.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_pointerDragged_2) (cl-defgeneric jm_pointerDragged_2 (this p1 p2)))
(cl-defmethod jm_pointerDragged_2 ((this TouchJ2ME) l_x l_y)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_pointerPressed_2) (cl-defgeneric jm_pointerPressed_2 (this p1 p2)))
(cl-defmethod jm_pointerPressed_2 ((this TouchJ2ME) l_x l_y)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_pointerReleased_2) (cl-defgeneric jm_pointerReleased_2 (this p1 p2)))
(cl-defmethod jm_pointerReleased_2 ((this TouchJ2ME) l_x l_y)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "TouchJ2ME" "org.allbinary.input")

