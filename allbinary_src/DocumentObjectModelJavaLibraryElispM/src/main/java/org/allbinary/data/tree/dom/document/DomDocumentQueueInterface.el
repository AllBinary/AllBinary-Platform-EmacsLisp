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
;;;; package org.allbinary.data.tree.dom.document

(defclass DomDocumentQueueInterface (JObject)
  ())

(defun DomDocumentQueueInterface.jnew_0 ()
  (let ((this (make-instance 'DomDocumentQueueInterface)))
    (DomDocumentQueueInterface.jinit_0 this)
    this))

(defun DomDocumentQueueInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_offer_1) (cl-defgeneric jm_offer_1 (this p1)))
(cl-defmethod jm_offer_1 ((this DomDocumentQueueInterface) l_domDocumentMappingInterface)
  (JR.throw (JR.newException "AbstractMethodError" "offer")))

    
(unless (fboundp 'jm_remove_0) (cl-defgeneric jm_remove_0 (this)))
(cl-defmethod jm_remove_0 ((this DomDocumentQueueInterface))
  (JR.throw (JR.newException "AbstractMethodError" "remove")))


(JR.classPackage "DomDocumentQueueInterface" "org.allbinary.data.tree.dom.document")

