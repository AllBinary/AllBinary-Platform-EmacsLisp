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
;;;; package org.allbinary.graphics

(defclass IdentifierInterface (JObject)
  ())

(defun IdentifierInterface.jnew_0 ()
  (let ((this (make-instance 'IdentifierInterface)))
    (IdentifierInterface.jinit_0 this)
    this))

(defun IdentifierInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getId_0) (cl-defgeneric jm_getId_0 (this)))
(cl-defmethod jm_getId_0 ((this IdentifierInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getId")))


(JR.classPackage "IdentifierInterface" "org.allbinary.graphics")

