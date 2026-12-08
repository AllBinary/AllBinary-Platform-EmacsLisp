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
;;;; package org.allbinary.business.context.modules.storefront.statistics.users

(defclass StoreFrontUsersStatisticsView (JObject)
  ((f_storeFrontUsersStatisticsInterface :initform nil)))

(JR.registerInterfaces (quote StoreFrontUsersStatisticsView) (quote (DomNodeInterface )))

    
(defun StoreFrontUsersStatisticsView.jnew_1 (l_storeFrontUsersStatisticsInterface)
  (let ((this (make-instance 'StoreFrontUsersStatisticsView)))
    (StoreFrontUsersStatisticsView.jinit_1 this l_storeFrontUsersStatisticsInterface)
    this))

(defun StoreFrontUsersStatisticsView.jinit_1 (this l_storeFrontUsersStatisticsInterface)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeFrontUsersStatisticsInterface) l_storeFrontUsersStatisticsInterface)))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this StoreFrontUsersStatisticsView) l_document)
  (let (l_hashMap l_node)
    (cl-block jreturn
        (setf l_hashMap (jm_toHashMap_0 (JR.lexicalField this 'f_storeFrontUsersStatisticsInterface)))
        (setf l_node (ModDomHelper.jm_createNameValueNodes_3 l_document (slot-value (StoreFrontUsersStatisticsData.jm_getInstance_0) 'f_NAME) l_hashMap))
        (cl-return-from jreturn l_node))))
(JR.inheritStatics "StoreFrontUsersStatisticsView" "DomNodeInterface")


(JR.classPackage "StoreFrontUsersStatisticsView" "org.allbinary.business.context.modules.storefront.statistics.users")

