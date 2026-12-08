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
;;;; package org.allbinary.business.user.commerce.inventory.item

(defclass ItemInfo (JObject)
  ((f_type :initform nil)
   (f_view :initform nil)
   (f_data :initform nil)
   (f_creationDate :initform nil)
   (f_lastModified :initform nil)))

    
(defun ItemInfo.jnew_0 ()
  (let ((this (make-instance 'ItemInfo)))
    (ItemInfo.jinit_0 this)
    this))

(defun ItemInfo.jinit_0 (this)
    
    
    
    
    
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "ItemInfo" "org.allbinary.business.user.commerce.inventory.item")

