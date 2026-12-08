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
;;;; package org.allbinary.game.displayable.canvas

(defclass MenuListener (JObject)
  ())

(JR.registerInterfaces (quote MenuListener) (quote (GameKeyEventSourceInterface )))

(defun MenuListener.jnew_0 ()
  (let ((this (make-instance 'MenuListener)))
    (MenuListener.jinit_0 this)
    this))

(defun MenuListener.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this MenuListener))
  (JR.throw (JR.newException "AbstractMethodError" "open")))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this MenuListener))
  (JR.throw (JR.newException "AbstractMethodError" "close")))
(JR.inheritStatics "MenuListener" "GameKeyEventSourceInterface")


(JR.classPackage "MenuListener" "org.allbinary.game.displayable.canvas")

