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

(defclass ItemFactoryUnused (JObject)
  ())

    
(defun ItemFactoryUnused.jnew_0 ()
  (let ((this (make-instance 'ItemFactoryUnused)))
    (ItemFactoryUnused.jinit_0 this)
    this))

(defun ItemFactoryUnused.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ItemFactoryUnused.jm_getInstance_1__1 (l_hashMap)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Item.jnew_1 l_hashMap)))))

    
(defun ItemFactoryUnused.jm_getInstance_1__2 (l_request)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (Item.jnew_1 (jm_toHashMap_0 (RequestParams.jnew_1 l_request)))))))

(defun ItemFactoryUnused.jm_getInstance_1 (l_request)
  (JR.overload (list
    (list (function ItemFactoryUnused.jm_getInstance_1__1) (list "L:HashMap"))
    (list (function ItemFactoryUnused.jm_getInstance_1__2) (list "L:HttpServletRequest"))) l_request))


(JR.classPackage "ItemFactoryUnused" "org.allbinary.business.user.commerce.inventory.item")

