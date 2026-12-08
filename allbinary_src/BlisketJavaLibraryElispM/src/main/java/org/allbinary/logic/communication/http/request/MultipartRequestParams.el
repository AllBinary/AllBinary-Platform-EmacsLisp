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
;;;; package org.allbinary.logic.communication.http.request

(defclass MultipartRequestParams (RequestParams)
  ((f_logUtil :initform nil)
   (f_special :initform nil)))

    
(defun MultipartRequestParams.jnew_1 (l_request)
  (let ((this (make-instance 'MultipartRequestParams)))
    (MultipartRequestParams.jinit_1 this l_request)
    this))

(defun MultipartRequestParams.jinit_1 (this l_request)
  (JR.overload (list
    (list (function MultipartRequestParams.jinit_1__1) (list "?" "L:HttpServletRequest"))
    (list (function MultipartRequestParams.jinit_1__2) (list "?" "L:PageContext"))) this l_request))

(defun MultipartRequestParams.jinit_1__1 (this l_request)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RequestParams" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_special) nil) nil)
        (jm_processMultipartRequest_1 this l_request)))
  this)

    
(defun MultipartRequestParams.jinit_1__2 (this l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "RequestParams" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_special) nil) nil)
        (jm_processMultipartRequest_1 this (jm_getRequest_0 l_pageContext))))
  this)

    
(unless (fboundp 'jm_setSpecial_0) (cl-defgeneric jm_setSpecial_0 (this)))
(cl-defmethod jm_setSpecial_0 ((this MultipartRequestParams))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_special) t))))

    
(unless (fboundp 'jm_processMultipartRequest_1) (cl-defgeneric jm_processMultipartRequest_1 (this p1)))
(cl-defmethod jm_processMultipartRequest_1 ((this MultipartRequestParams) l_request)
  (let (l_specialRequest l_multipartRequestList l_fileItemArray l_size l_fileItem l_name l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_specialRequest (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_multipartRequestList (jm_getFileItemStreamList_1 (AbFileUploadFactory.jm_getInstance_0) l_request))
            (if (not (null l_multipartRequestList))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "FileItem List Size: " (JR.str (jm_size_0 l_multipartRequestList))) this "processMultipartRequest()")))
                (setf l_fileItemArray (jm_toArray_0 l_multipartRequestList))
                (setf l_size (length l_fileItemArray))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (setf l_fileItem (aref l_fileItemArray l_index))
                    (setf l_name (jm_getName_0 l_fileItem))
                    (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_name)
                        (progn
                        (jm_put_2 l_specialRequest (jm_getFieldName_0 l_fileItem) (jm_getString_0 l_fileItem)))
                        (progn
                        (jm_put_2 l_specialRequest (jm_getFieldName_0 l_fileItem) l_fileItem))))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Special Request Data: " (jm_toString_0 l_specialRequest)) this "processMultipartRequest()")))
                (jm_setSpecial_0 this)
                (jm_setMap_1 this l_specialRequest)))) (error (cond
 ((JR.catchMatches jcaught (quote (InvalidContentTypeException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Using Normal RequestParams" this "processMultipartRequest()")))
            (JR.superCall (quote RequestParams) (function jm_setMap_1) this (jm_getParameterMap_0 l_request))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUESTERROR))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Should Not Occur" this "processMultipartRequest()")))
            (JR.superCall (quote RequestParams) (function jm_setMap_1) this (jm_getParameterMap_0 l_request)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this MultipartRequestParams))
  (let ()
    (cl-block jreturn
        (if (JR.lexicalField this 'f_special)
            (progn
            (cl-return-from jreturn (jm_getMap_0 this)))
            (progn
            (cl-return-from jreturn (JR.superCall (quote RequestParams) (function jm_toHashMap_0) this)))))))
(JR.inheritStatics "MultipartRequestParams" "RequestParams")


(JR.classPackage "MultipartRequestParams" "org.allbinary.logic.communication.http.request")

