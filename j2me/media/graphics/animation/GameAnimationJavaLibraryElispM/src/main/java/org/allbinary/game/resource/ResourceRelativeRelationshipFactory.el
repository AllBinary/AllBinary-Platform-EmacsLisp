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

(defclass ResourceRelativeRelationshipFactory (JObject)
  ((f_basicArrayListUtil :initform nil)
   (f_hashtable :initform nil)
   (f_initialized :initform nil)))

(JR.registerInterfaces (quote ResourceRelativeRelationshipFactory) (quote (ResourceRelativeRelationshipFactoryInterface )))

(defun ResourceRelativeRelationshipFactory.jnew_0 ()
  (let ((this (make-instance 'ResourceRelativeRelationshipFactory)))
    (ResourceRelativeRelationshipFactory.jinit_0 this)
    this))

(defun ResourceRelativeRelationshipFactory.jinit_0 (this)
    (setf (slot-value this 'f_basicArrayListUtil) (BasicArrayListUtil.jm_getInstance_0))
    (setf (slot-value this 'f_hashtable) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
    
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this ResourceRelativeRelationshipFactory) l_level)
  (let ()
    (cl-block jreturn
        (jm_setInitialized_1 this t))))

    
(unless (fboundp 'jm_getResourceRelativeRelationshipList_1) (cl-defgeneric jm_getResourceRelativeRelationshipList_1 (this p1)))
(cl-defmethod jm_getResourceRelativeRelationshipList_1 ((this ResourceRelativeRelationshipFactory) l_resource)
  (let (l_listCanBeNull)
    (cl-block jreturn
        (setf l_listCanBeNull (jm_get_1 (JR.lexicalField this 'f_hashtable) l_resource))
        (if (null l_listCanBeNull)
            (progn
            (cl-return-from jreturn (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))))
        (cl-return-from jreturn l_listCanBeNull))))

    
(unless (fboundp 'jm_addResourceRelativeRelationship_2) (cl-defgeneric jm_addResourceRelativeRelationship_2 (this p1 p2)))
(cl-defmethod jm_addResourceRelativeRelationship_2 ((this ResourceRelativeRelationshipFactory) l_resource l_hardPoint)
  (let (l_list)
    (cl-block jreturn
        (setf l_list (jm_getResourceRelativeRelationshipList_1 this l_resource))
        (if (eq l_list (jm_getImmutableInstance_0 (JR.lexicalField this 'f_basicArrayListUtil)))
            (progn
            (setf l_list (BasicArrayListD.jnew_0))))
        (jm_add_1 l_list l_hardPoint)
        (jm_put_2 (JR.lexicalField this 'f_hashtable) l_resource l_list))))

    
(unless (fboundp 'jm_isLoadingLevel_1) (cl-defgeneric jm_isLoadingLevel_1 (this p1)))
(cl-defmethod jm_isLoadingLevel_1 ((this ResourceRelativeRelationshipFactory) l_level)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isFeature_0) (cl-defgeneric jm_isFeature_0 (this)))
(cl-defmethod jm_isFeature_0 ((this ResourceRelativeRelationshipFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setInitialized_1) (cl-defgeneric jm_setInitialized_1 (this p1)))
(cl-defmethod jm_setInitialized_1 ((this ResourceRelativeRelationshipFactory) l_initialized)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_initialized) l_initialized))))

    
(unless (fboundp 'jm_isInitialized_0) (cl-defgeneric jm_isInitialized_0 (this)))
(cl-defmethod jm_isInitialized_0 ((this ResourceRelativeRelationshipFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_initialized)))))
(JR.inheritStatics "ResourceRelativeRelationshipFactory" "ResourceRelativeRelationshipFactoryInterface")


(JR.classPackage "ResourceRelativeRelationshipFactory" "org.allbinary.game.resource")

