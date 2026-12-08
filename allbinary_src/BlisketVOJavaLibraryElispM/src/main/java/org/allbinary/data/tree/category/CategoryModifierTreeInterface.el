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
;;;; package org.allbinary.data.tree.category

(defclass CategoryModifierTreeInterface (JObject)
  ())

(defun CategoryModifierTreeInterface.jnew_0 ()
  (let ((this (make-instance 'CategoryModifierTreeInterface)))
    (CategoryModifierTreeInterface.jinit_0 this)
    this))

(defun CategoryModifierTreeInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_insert_2) (cl-defgeneric jm_insert_2 (this p1 p2)))
(cl-defmethod jm_insert_2 ((this CategoryModifierTreeInterface) l_parentCategoryInterface l_newChildCategoryInterface)
  (JR.throw (JR.newException "AbstractMethodError" "insert")))

    
(unless (fboundp 'jm_delete_2) (cl-defgeneric jm_delete_2 (this p1 p2)))
(cl-defmethod jm_delete_2 ((this CategoryModifierTreeInterface) l_parentCategoryInterface l_newChildCategoryInterface)
  (JR.throw (JR.newException "AbstractMethodError" "delete")))


(JR.classPackage "CategoryModifierTreeInterface" "org.allbinary.data.tree.category")

