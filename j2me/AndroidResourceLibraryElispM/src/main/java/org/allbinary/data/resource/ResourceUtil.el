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
;;;; package org.allbinary.data.resource

;Android
(defclass ResourceUtil (JObject)
  ((f_logUtil :initform nil)
   (f_context :initform nil)
   (f_resources :initform nil)
   (f_hashMap :initform nil)))

(defvar ResourceUtil.jcell_instance :jnone)
(defun ResourceUtil.jstatic_instance ()
  (when (eq ResourceUtil.jcell_instance :jnone) (setq ResourceUtil.jcell_instance nil) (setq ResourceUtil.jcell_instance (ResourceUtil.jnew_0)))
  ResourceUtil.jcell_instance)
(defun ResourceUtil.jset_instance (value) (setq ResourceUtil.jcell_instance value))
(gv-define-simple-setter ResourceUtil.jstatic_instance ResourceUtil.jset_instance)

    
(defun ResourceUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (ResourceUtil.jstatic_instance)))))

    
(defun ResourceUtil.jnew_0 ()
  (let ((this (make-instance 'ResourceUtil)))
    (ResourceUtil.jinit_0 this)
    this))

(defun ResourceUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_context) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
    (setf (slot-value this 'f_resources) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
    (setf (slot-value this 'f_hashMap) (jm_createHashtable_0 (StdUtil.jm_getInstance_0)))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setLoadingPaths_2) (cl-defgeneric jm_setLoadingPaths_2 (this p1 p2)))
(cl-defmethod jm_setLoadingPaths_2 ((this ResourceUtil) l_path l_ext)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED) this "setLoadingPaths"))))

    
(unless (fboundp 'jm_getContext_0) (cl-defgeneric jm_getContext_0 (this)))
(cl-defmethod jm_getContext_0 ((this ResourceUtil))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_context)))))

    
(unless (fboundp 'jm_setContextFromActivity_1) (cl-defgeneric jm_setContextFromActivity_1 (this p1)))
(cl-defmethod jm_setContextFromActivity_1 ((this ResourceUtil) l_activity)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_context) l_activity))))

    
(unless (fboundp 'jm_setContext_1) (cl-defgeneric jm_setContext_1 (this p1)))
(cl-defmethod jm_setContext_1 ((this ResourceUtil) l_aContext)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_context) l_aContext))))

    
(unless (fboundp 'jm_getResourceId_1) (cl-defgeneric jm_getResourceId_1 (this p1)))
(cl-defmethod jm_getResourceId_1 ((this ResourceUtil) l_resource)
  (let (l_value)
    (cl-block jreturn
        (setf l_value (jm_get_1 (JR.lexicalField this 'f_hashMap) l_resource))
        (if (not (eq (DebugFactory.jm_getInstance_0) (NoDebug.jm_getInstance_0)))
            (progn
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_resource) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON)) (jm_toString_0 l_value))) this "getResourceId")))
        (cl-return-from jreturn l_value))))

    
(unless (fboundp 'jm_addResource_2) (cl-defgeneric jm_addResource_2 (this p1 p2)))
(cl-defmethod jm_addResource_2 ((this ResourceUtil) l_resource l_value)
  (let ()
    (cl-block jreturn
        (if (not (eq (DebugFactory.jm_getInstance_0) (NoDebug.jm_getInstance_0)))
            (progn
            (PreLogUtil.jm_put_3 (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) l_resource) (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON)) (jm_toString_0 l_value))) this "addResource")
            (if (jm_containsDuplicate_2 this l_resource l_value)
                (progn
                (ForcedLogUtil.jm_log_2 (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Found Duplicate Resource: ") l_resource)) this)))))
        (jm_put_2 (JR.lexicalField this 'f_hashMap) l_resource l_value))))

    
(unless (fboundp 'jm_containsDuplicate_2) (cl-defgeneric jm_containsDuplicate_2 (this p1 p2)))
(cl-defmethod jm_containsDuplicate_2 ((this ResourceUtil) l_resource l_value)
  (let (l_objectArray l_integer l_index)
    (cl-block jreturn
        (setf l_objectArray (jm_getKeysAsArray_1 (HashtableUtil.jm_getInstance_0) (JR.lexicalField this 'f_hashMap)))
        (progn
            (setf l_index (length l_objectArray))
            (cl-block jbreak (while (>= (setf l_index (JR.i32 (- l_index 1))) 0)
                (cl-block jcontinue
            (setf l_integer (jm_get_1 (JR.lexicalField this 'f_hashMap) (aref l_objectArray l_index)))
            (if (not (eq l_resource (aref l_objectArray l_index)))
                (progn
                (if (not (eq l_value l_integer))
                    (progn
                    (if (= (jm_intValue_0 l_value) (jm_intValue_0 l_integer))
                        (progn
                        (cl-return-from jreturn t)))))))))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_setResources_1) (cl-defgeneric jm_setResources_1 (this p1)))
(cl-defmethod jm_setResources_1 ((this ResourceUtil) l_resources)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Resource Loader: ") (JR.className l_resources))) this "setResources")
        (setf (JR.lexicalField this 'f_resources) l_resources))))

    
(unless (fboundp 'jm_getResourceAsStream_1) (cl-defgeneric jm_getResourceAsStream_1 (this p1)))
(cl-defmethod jm_getResourceAsStream_1 ((this ResourceUtil) l_resource)
  (let (l_integer l_id l_resources l_inputStream)
    (cl-block jreturn
        (setf l_integer (jm_get_1 (JR.lexicalField this 'f_hashMap) l_resource))
        (setf l_id (jm_intValue_0 l_integer))
        (setf l_resources (JR.lexicalField this 'f_resources))
        (setf l_inputStream (jm_openRawResource_1 l_resources l_id))
        (if (not (null l_inputStream))
            (progn
            (cl-return-from jreturn l_inputStream)))
        (cl-return-from jreturn l_inputStream))))


(JR.classPackage "ResourceUtil" "org.allbinary.data.resource")

