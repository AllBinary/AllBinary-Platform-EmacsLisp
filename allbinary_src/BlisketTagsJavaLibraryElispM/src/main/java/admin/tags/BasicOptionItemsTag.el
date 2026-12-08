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
;;;; package admin.tags

(defclass BasicOptionItemsTag (TableTag)
  ((f_propertiesHashMap :initform nil)))

    
(defun BasicOptionItemsTag.jnew_0 ()
  (let ((this (make-instance 'BasicOptionItemsTag)))
    (BasicOptionItemsTag.jinit_0 this)
    this))

(defun BasicOptionItemsTag.jinit_0 (this)
  (JR.superInit "TableTag" 0 this)
    
  (let ()
    (cl-block jreturn
        (jm_setTagHelperFactory_1 this (BasicOptionItemsHelperFactory.jnew_0))
        (jm_setTagRequestHelperFactory_1 this (BasicOptionItemsRequestHelperFactory.jnew_0))))
  this)
(JR.inheritStatics "BasicOptionItemsTag" "TableTag")


(JR.classPackage "BasicOptionItemsTag" "admin.tags")

