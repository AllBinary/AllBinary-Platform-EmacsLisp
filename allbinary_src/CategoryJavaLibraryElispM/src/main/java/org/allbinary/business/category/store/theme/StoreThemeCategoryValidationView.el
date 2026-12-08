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
;;;; package org.allbinary.business.category.store.theme

(defclass StoreThemeCategoryValidationView (StoreThemeCategoryView)
  ())

(JR.registerInterfaces (quote StoreThemeCategoryValidationView) (quote (ValidationInterface )))

    
(defun StoreThemeCategoryValidationView.jnew_1 (l_categoryInterface)
  (let ((this (make-instance 'StoreThemeCategoryValidationView)))
    (StoreThemeCategoryValidationView.jinit_1 this l_categoryInterface)
    this))

(defun StoreThemeCategoryValidationView.jinit_1 (this l_categoryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "StoreThemeCategoryView" 1 this l_categoryInterface) nil)))
  this)

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this StoreThemeCategoryValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_toValidationInfoDoc_0) (cl-defgeneric jm_toValidationInfoDoc_0 (this)))
(cl-defmethod jm_toValidationInfoDoc_0 ((this StoreThemeCategoryValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toValidationInfoNode_1) (cl-defgeneric jm_toValidationInfoNode_1 (this p1)))
(cl-defmethod jm_toValidationInfoNode_1 ((this StoreThemeCategoryValidationView) l_document)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_validationInfo_0) (cl-defgeneric jm_validationInfo_0 (this)))
(cl-defmethod jm_validationInfo_0 ((this StoreThemeCategoryValidationView))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Error"))))
(JR.inheritStatics "StoreThemeCategoryValidationView" "StoreThemeCategoryView")
(JR.inheritStatics "StoreThemeCategoryValidationView" "ValidationInterface")


(JR.classPackage "StoreThemeCategoryValidationView" "org.allbinary.business.category.store.theme")

