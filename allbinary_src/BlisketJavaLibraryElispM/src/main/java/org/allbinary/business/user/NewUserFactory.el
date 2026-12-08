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
;;;; package org.allbinary.business.user

(defclass NewUserFactory (JObject)
  ())

    
(defun NewUserFactory.jnew_0 ()
  (let ((this (make-instance 'NewUserFactory)))
    (NewUserFactory.jinit_0 this)
    this))

(defun NewUserFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun NewUserFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (User.jnew_0)))))

    
(defun NewUserFactory.jm_getInstance_1 (l_transformInfoInterface)
  (let (l_httpTransformInfoInterface l_httpServletRequest l_hashMap l_role)
    (cl-block jreturn
        (setf l_httpTransformInfoInterface l_transformInfoInterface)
        (setf l_httpServletRequest (jm_getRequest_0 (jm_getPageContext_0 l_httpTransformInfoInterface)))
        (setf l_hashMap (jm_toHashMap_0 (RequestParams.jnew_1 l_httpServletRequest)))
        (setf l_role (jm_get_1 (jm_getPropertiesHashMap_0 l_httpTransformInfoInterface) (JR.toString (UserRoleData.jstatic_NAME))))
        (jm_put_2 l_hashMap (JR.toString (UserRoleData.jstatic_NAME)) l_role)
        (cl-return-from jreturn (CreateUserFactory.jm_getInstance_1 l_hashMap)))))

    
(defun NewUserFactory.jm_getInstance_2 (l_httpServletRequest l_propertiesHashMap)
  (let (l_requestHashMap l_roleString)
    (cl-block jreturn
        (if (not (null l_propertiesHashMap))
            (progn
            (setf l_requestHashMap (jm_toHashMap_0 (RequestParams.jnew_1 l_httpServletRequest)))
            (setf l_roleString (jm_get_1 l_propertiesHashMap (JR.toString (UserRoleData.jstatic_NAME))))
            (jm_put_2 l_requestHashMap (JR.toString (UserRoleData.jstatic_NAME)) l_roleString)
            (cl-return-from jreturn (CreateUserFactory.jm_getInstance_1 l_requestHashMap)))
            (progn
            (JR.throw (JR.newException "Exception" "Null HashMap")))))))


(JR.classPackage "NewUserFactory" "org.allbinary.business.user")

