;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2007 AllBinary 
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
;;;; package org.allbinary.logic.util.cache

(defclass CacheType (JObject)
  ((f_vendor :initform nil)
   (f_type :initform nil)))

    
(defun CacheType.jnew_2 (l_vendor l_type)
  (let ((this (make-instance 'CacheType)))
    (CacheType.jinit_2 this l_vendor l_type)
    this))

(defun CacheType.jinit_2 (this l_vendor l_type)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_vendor) l_vendor)
        (setf (JR.lexicalField this 'f_type) l_type)))
  this)

    
(unless (fboundp 'jm_getVendor_0) (cl-defgeneric jm_getVendor_0 (this)))
(cl-defmethod jm_getVendor_0 ((this CacheType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_vendor)))))

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this CacheType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_type)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this CacheType))
  (let (l_stringBuffer)
    (cl-block jreturn
        (setf l_stringBuffer (StringMaker.jnew_0))
        (jm_append_1 l_stringBuffer "CacheType: Vendor: ")
        (jm_append_1 l_stringBuffer (jm_getVendor_0 this))
        (jm_append_1 l_stringBuffer " Type: ")
        (jm_append_1 l_stringBuffer (jm_getType_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))


(JR.classPackage "CacheType" "org.allbinary.logic.util.cache")

