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

;J2ME
(defclass ResourceUtil (JObject)
  ((f_logUtil :initform nil)))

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
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_setLoadingPaths_2) (cl-defgeneric jm_setLoadingPaths_2 (this p1 p2)))
(cl-defmethod jm_setLoadingPaths_2 ((this ResourceUtil) l_path l_ext)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (CommonStrings.jm_getInstance_0) 'f_NOT_IMPLEMENTED) this "setLoadingPaths"))))

    
(unless (fboundp 'jm_getResourceAsStream_1) (cl-defgeneric jm_getResourceAsStream_1 (this p1)))
(cl-defmethod jm_getResourceAsStream_1 ((this ResourceUtil) l_resource)
  (let (l_inputStream l_stringMaker l_index l_resourcePath l_RES l_COLON l_RESOURCE_STRING)
    (cl-block jreturn
        (setf l_inputStream (jm_getResourceAsStream_1 (JR.className l_resource) l_resource))
        (if (null l_inputStream)
            (progn
            (setf l_inputStream (jm_getResourceAsStreamAtStart_2 this l_resource 2))
            (if (null l_inputStream)
                (progn
                (setf l_inputStream (jm_getResourceAsStreamAtStart_2 this l_resource 1))
                (if (null l_inputStream)
                    (progn
                    (setf l_stringMaker (StringMaker.jnew_0))
                    (setf l_index (JR.lastIndexOf l_resource ?\/))
                    (setf l_resourcePath (JR.substring l_resource (JR.i32 (+ l_index 1))))
                    (setf l_inputStream (jm_getResourceAsStream_1 (JR.className l_resource) l_resourcePath))
                    (if (null l_inputStream)
                        (progn
                        (setf l_resourcePath (JR.substring l_resource l_index))
                        (setf l_inputStream (jm_getResourceAsStream_1 (JR.className l_resource) l_resourcePath))
                        (if (null l_inputStream)
                            (progn
                            (setf l_RES "res")
                            (setf l_resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker l_RES) (JR.substring l_resource l_index))))
                            (setf l_inputStream (jm_getResourceAsStream_1 (JR.className l_resource) l_resourcePath))
                            (if (null l_inputStream)
                                (progn
                                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                                (setf l_resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker "/") l_RES) (JR.substring l_resource l_index))))
                                (setf l_inputStream (jm_getResourceAsStream_1 (JR.className l_resource) l_resourcePath))
                                (setf l_COLON (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON))
                                (if (null l_inputStream)
                                    (progn
                                    (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                                    (setf l_resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker l_RES) l_COLON) (JR.substring l_resource l_index))))
                                    (setf l_inputStream (jm_getResourceAsStream_1 (JR.className l_resource) l_resourcePath))
                                    (if (null l_inputStream)
                                        (progn
                                        (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                                        (setf l_resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker l_RES) l_COLON) (JR.substring l_resource (JR.i32 (+ l_index 1))))))
                                        (setf l_inputStream (jm_getResourceAsStream_1 (JR.className l_resource) l_resourcePath))
                                        (if (null l_inputStream)
                                            (progn
                                            (setf l_RESOURCE_STRING "resource")
                                            (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                                            (setf l_resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker l_RESOURCE_STRING) l_COLON) (JR.substring l_resource l_index))))
                                            (setf l_inputStream (jm_getResourceAsStream_1 (JR.className l_resource) l_resourcePath))
                                            (if (null l_inputStream)
                                                (progn
                                                (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                                                (setf l_resourcePath (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker l_RESOURCE_STRING) l_COLON) (JR.substring l_resource (JR.i32 (+ l_index 1))))))
                                                (setf l_inputStream (jm_getResourceAsStream_1 (JR.className l_resource) l_resourcePath))
                                                (if (null l_inputStream)
                                                    (progn
                                                    (jm_delete_2 l_stringMaker 0 (jm_length_0 l_stringMaker))
                                                    (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 l_stringMaker "Unable to obtain: ") l_resource))))))))))))))))))))))))))
        (cl-return-from jreturn l_inputStream))))

    
(unless (fboundp 'jm_getResourceAsStreamAtStart_2) (cl-defgeneric jm_getResourceAsStreamAtStart_2 (this p1 p2)))
(cl-defmethod jm_getResourceAsStreamAtStart_2 ((this ResourceUtil) l_resource l_startIndex)
  (let (l_stringMaker l_index l_resourcePath l_inputStream)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_index (JR.indexOf l_resource (slot-value (CommonSeps.jm_getInstance_0) 'f_COLON)))
        (setf l_resourcePath (JR.substring l_resource (JR.i32 (+ l_index l_startIndex))))
        (setf l_inputStream (jm_getResourceAsStream_1 (JR.className l_resource) l_resourcePath))
        (if (not (null l_inputStream))
            (progn
            (cl-return-from jreturn l_inputStream)))
        (cl-return-from jreturn l_inputStream))))

    
(unless (fboundp 'jm_addResource_2) (cl-defgeneric jm_addResource_2 (this p1 p2)))
(cl-defmethod jm_addResource_2 ((this ResourceUtil) l_resource l_value)
  (let ()
    (cl-block jreturn nil)))


(JR.classPackage "ResourceUtil" "org.allbinary.data.resource")

