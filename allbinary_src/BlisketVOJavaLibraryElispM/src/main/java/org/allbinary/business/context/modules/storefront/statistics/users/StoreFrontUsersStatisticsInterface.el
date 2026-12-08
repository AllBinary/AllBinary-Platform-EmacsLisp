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

;import org.allbinary.business.user.commerce.money.Money;
(defclass StoreFrontUsersStatisticsInterface (JObject)
  ())

(JR.registerInterfaces (quote StoreFrontUsersStatisticsInterface) (quote (TableMappingInterface )))

(defun StoreFrontUsersStatisticsInterface.jnew_0 ()
  (let ((this (make-instance 'StoreFrontUsersStatisticsInterface)))
    (StoreFrontUsersStatisticsInterface.jinit_0 this)
    this))

(defun StoreFrontUsersStatisticsInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getNumberOfUsers_0) (cl-defgeneric jm_getNumberOfUsers_0 (this)))
(cl-defmethod jm_getNumberOfUsers_0 ((this StoreFrontUsersStatisticsInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getNumberOfUsers")))

    
(unless (fboundp 'jm_getNumberOfUsersByRole_1) (cl-defgeneric jm_getNumberOfUsersByRole_1 (this p1)))
(cl-defmethod jm_getNumberOfUsersByRole_1 ((this StoreFrontUsersStatisticsInterface) l_role)
  (JR.throw (JR.newException "AbstractMethodError" "getNumberOfUsersByRole")))
(JR.inheritStatics "StoreFrontUsersStatisticsInterface" "TableMappingInterface")


(JR.classPackage "StoreFrontUsersStatisticsInterface" "org.allbinary.business.context.modules.storefront.statistics.users")

