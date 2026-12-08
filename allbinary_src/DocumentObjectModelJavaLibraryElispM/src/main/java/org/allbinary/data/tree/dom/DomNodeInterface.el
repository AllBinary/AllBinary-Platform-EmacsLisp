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
;;;; package org.allbinary.data.tree.dom

(defclass DomNodeInterface (JObject)
  ())

(defun DomNodeInterface.jnew_0 ()
  (let ((this (make-instance 'DomNodeInterface)))
    (DomNodeInterface.jinit_0 this)
    this))

(defun DomNodeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this DomNodeInterface) l_document)
  (JR.throw (JR.newException "AbstractMethodError" "toXmlNode")))


(JR.classPackage "DomNodeInterface" "org.allbinary.data.tree.dom")

