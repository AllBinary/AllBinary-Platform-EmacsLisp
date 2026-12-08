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
;;;; package org.allbinary.game.resource

(defclass ResourceRelativeRelationshipFactoryInterface (JObject)
  ())

(JR.registerInterfaces (quote ResourceRelativeRelationshipFactoryInterface) (quote (GameFeatureControlledInterface )))

(defun ResourceRelativeRelationshipFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'ResourceRelativeRelationshipFactoryInterface)))
    (ResourceRelativeRelationshipFactoryInterface.jinit_0 this)
    this))

(defun ResourceRelativeRelationshipFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getResourceRelativeRelationshipList_1) (cl-defgeneric jm_getResourceRelativeRelationshipList_1 (this p1)))
(cl-defmethod jm_getResourceRelativeRelationshipList_1 ((this ResourceRelativeRelationshipFactoryInterface) l_resource)
  (JR.throw (JR.newException "AbstractMethodError" "getResourceRelativeRelationshipList")))

    
(unless (fboundp 'jm_addResourceRelativeRelationship_2) (cl-defgeneric jm_addResourceRelativeRelationship_2 (this p1 p2)))
(cl-defmethod jm_addResourceRelativeRelationship_2 ((this ResourceRelativeRelationshipFactoryInterface) l_resource l_relativeRelationship)
  (JR.throw (JR.newException "AbstractMethodError" "addResourceRelativeRelationship")))
(JR.inheritStatics "ResourceRelativeRelationshipFactoryInterface" "GameFeatureControlledInterface")


(JR.classPackage "ResourceRelativeRelationshipFactoryInterface" "org.allbinary.game.resource")

