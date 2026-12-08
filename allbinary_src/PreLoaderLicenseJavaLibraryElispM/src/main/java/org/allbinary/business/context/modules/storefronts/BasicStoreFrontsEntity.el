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
;;;; package org.allbinary.business.context.modules.storefronts

(defclass BasicStoreFrontsEntity (InitSql)
  ((f_logUtil :initform nil)
   (f_tableName :initform nil)))

    
(defun BasicStoreFrontsEntity.jnew_0 ()
  (let ((this (make-instance 'BasicStoreFrontsEntity)))
    (BasicStoreFrontsEntity.jinit_0 this)
    this))

(defun BasicStoreFrontsEntity.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "InitSql" 1 this (UserDbInitInfo.jnew_0))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tableName) "storefronts") nil)
        (jm_setTable_1 this (JR.lexicalField this 'f_tableName))))
  this)

    
(unless (fboundp 'jm_getStoreFrontInterface_1) (cl-defgeneric jm_getStoreFrontInterface_1 (this p1)))
(cl-defmethod jm_getStoreFrontInterface_1 ((this BasicStoreFrontsEntity) l_name)
  (let (l_keysAndValues l_storeHashMap)
    (cl-block jreturn
        (setf l_keysAndValues (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (jm_put_2 l_keysAndValues (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME) l_name)
        (setf l_storeHashMap (JR.superCall (quote InitSql) (function jm_getRow_1) this l_keysAndValues))
        (if (null l_storeHashMap)
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "No Such Store: " l_name)))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_FACTORYERROR))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "StoreFront: " (jm_toString_0 l_storeHashMap)) this "getStore()")))
        (cl-return-from jreturn (BasicStoreFront.jnew_1 l_storeHashMap)))))
(JR.inheritStatics "BasicStoreFrontsEntity" "InitSql")


(JR.classPackage "BasicStoreFrontsEntity" "org.allbinary.business.context.modules.storefronts")

