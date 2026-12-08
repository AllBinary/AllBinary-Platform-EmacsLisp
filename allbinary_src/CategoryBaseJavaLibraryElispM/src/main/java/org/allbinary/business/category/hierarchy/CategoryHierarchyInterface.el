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
;;;; package org.allbinary.business.category.hierarchy

(defclass CategoryHierarchyInterface (JObject)
  ())

(defun CategoryHierarchyInterface.jnew_0 ()
  (let ((this (make-instance 'CategoryHierarchyInterface)))
    (CategoryHierarchyInterface.jinit_0 this)
    this))

(defun CategoryHierarchyInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getLevel_0) (cl-defgeneric jm_getLevel_0 (this)))
(cl-defmethod jm_getLevel_0 ((this CategoryHierarchyInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLevel")))

    
(unless (fboundp 'jm_getLevelString_0) (cl-defgeneric jm_getLevelString_0 (this)))
(cl-defmethod jm_getLevelString_0 ((this CategoryHierarchyInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLevelString")))

    
(unless (fboundp 'jm_getRoot_0) (cl-defgeneric jm_getRoot_0 (this)))
(cl-defmethod jm_getRoot_0 ((this CategoryHierarchyInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRoot")))

    
(unless (fboundp 'jm_getParent_0) (cl-defgeneric jm_getParent_0 (this)))
(cl-defmethod jm_getParent_0 ((this CategoryHierarchyInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getParent")))

    
(unless (fboundp 'jm_setLevel_1) (cl-defgeneric jm_setLevel_1 (this p1)))
(cl-defmethod jm_setLevel_1 ((this CategoryHierarchyInterface) l_level)
  (JR.throw (JR.newException "AbstractMethodError" "setLevel")))

    
(unless (fboundp 'jm_setRoot_1) (cl-defgeneric jm_setRoot_1 (this p1)))
(cl-defmethod jm_setRoot_1 ((this CategoryHierarchyInterface) l_categoryInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setRoot")))

    
(unless (fboundp 'jm_setParent_1) (cl-defgeneric jm_setParent_1 (this p1)))
(cl-defmethod jm_setParent_1 ((this CategoryHierarchyInterface) l_categoryInterface)
  (JR.throw (JR.newException "AbstractMethodError" "setParent")))


(JR.classPackage "CategoryHierarchyInterface" "org.allbinary.business.category.hierarchy")

