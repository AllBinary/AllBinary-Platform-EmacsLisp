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
;;;; package org.allbinary.business.advertisement.search.category

(defclass BasicAdvertisementCategory (JObject)
  ((f_categoryId :initform nil)))

(JR.registerInterfaces (quote BasicAdvertisementCategory) (quote (AdvertisementCategoryInterface )))

    
(defun BasicAdvertisementCategory.jnew_1 (l_categoryId)
  (let ((this (make-instance 'BasicAdvertisementCategory)))
    (BasicAdvertisementCategory.jinit_1 this l_categoryId)
    this))

(defun BasicAdvertisementCategory.jinit_1 (this l_categoryId)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_categoryId) l_categoryId)))
  this)

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicAdvertisementCategory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_categoryId)))))
(JR.inheritStatics "BasicAdvertisementCategory" "AdvertisementCategoryInterface")


(JR.classPackage "BasicAdvertisementCategory" "org.allbinary.business.advertisement.search.category")

