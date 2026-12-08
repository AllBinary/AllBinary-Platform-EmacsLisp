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

(defclass UpdateOrderTag (TableTag)
  ())

    
(defun UpdateOrderTag.jnew_0 ()
  (let ((this (make-instance 'UpdateOrderTag)))
    (UpdateOrderTag.jinit_0 this)
    this))

(defun UpdateOrderTag.jinit_0 (this)
  (JR.superInit "TableTag" 0 this)
  (let ()
    (cl-block jreturn
        (jm_setTagHelperFactory_1 this (UpdateOrderHelperFactory.jnew_0))
        (jm_setTagRequestHelperFactory_1 this (UpdateOrderHelperFactory.jnew_0))))
  this)
(JR.inheritStatics "UpdateOrderTag" "TableTag")


(JR.classPackage "UpdateOrderTag" "admin.tags")

