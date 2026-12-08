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
;;;; package org.allbinary.business.category

(defclass CategoryFactoryInterface (JObject)
  ())

(defun CategoryFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'CategoryFactoryInterface)))
    (CategoryFactoryInterface.jinit_0 this)
    this))

(defun CategoryFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getRootInstance_0) (cl-defgeneric jm_getRootInstance_0 (this)))
(cl-defmethod jm_getRootInstance_0 ((this CategoryFactoryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getRootInstance")))

    
(unless (fboundp 'jm_getRootInstance_1) (cl-defgeneric jm_getRootInstance_1 (this p1)))
(cl-defmethod jm_getRootInstance_1 ((this CategoryFactoryInterface) l_categoryPath)
  (JR.throw (JR.newException "AbstractMethodError" "getRootInstance")))

    
(unless (fboundp 'jm_getRootInstanceFromNode_1) (cl-defgeneric jm_getRootInstanceFromNode_1 (this p1)))
(cl-defmethod jm_getRootInstanceFromNode_1 ((this CategoryFactoryInterface) l_node)
  (JR.throw (JR.newException "AbstractMethodError" "getRootInstanceFromNode")))

    
(JR.defmethod jm_getInstance_3 ((this CategoryFactoryInterface) l_rootCategoryInterface l_parentCategoryInterface l_name)
  (JR.overload (list
    (list (lambda ( l_rootCategoryInterface l_parentCategoryInterface l_name) (JR.throw (JR.newException "AbstractMethodError" "getInstance"))) (list "L:CategoryInterface" "L:CategoryInterface" "S"))
    (list (lambda ( l_rootCategoryInterface l_parentCategoryInterface l_node) (JR.throw (JR.newException "AbstractMethodError" "getInstance"))) (list "L:CategoryInterface" "L:CategoryInterface" "L:Node"))
    (list (lambda ( l_rootCategoryInterface l_parentCategoryInterface l_categoryPropertiesHashMap) (JR.throw (JR.newException "AbstractMethodError" "getInstance"))) (list "L:CategoryInterface" "L:CategoryInterface" "L:HashMap"))) l_rootCategoryInterface l_parentCategoryInterface l_name))

    
    

(JR.classPackage "CategoryFactoryInterface" "org.allbinary.business.category")

