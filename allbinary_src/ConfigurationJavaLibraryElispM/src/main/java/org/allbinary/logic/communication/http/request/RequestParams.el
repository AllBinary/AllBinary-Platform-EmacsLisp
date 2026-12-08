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

;Note: if request is destroyed or messed up this will not work. Use fileRequestParams
(defclass RequestParams (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_map :initform nil)
   (f_KEY :initform nil)
   (f_VALUE :initform nil)))

    
(defun RequestParams.jnew_0 ()
  (let ((this (make-instance 'RequestParams)))
    (RequestParams.jinit_0 this)
    this))

(defun RequestParams.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    (setf (slot-value this 'f_KEY) "Key: ")
    (setf (slot-value this 'f_VALUE) " Value: ")
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "New RequestParams Size: 0" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(defun RequestParams.jnew_1 (l_request)
  (let ((this (make-instance 'RequestParams)))
    (RequestParams.jinit_1 this l_request)
    this))

(defun RequestParams.jinit_1 (this l_request)
  (JR.overload (list
    (list (function RequestParams.jinit_1__1) (list "?" "L:HttpServletRequest"))
    (list (function RequestParams.jinit_1__2) (list "?" "L:PageContext"))) this l_request))

(defun RequestParams.jinit_1__1 (this l_request)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    (setf (slot-value this 'f_KEY) "Key: ")
    (setf (slot-value this 'f_VALUE) " Value: ")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_map) (jm_getParameterMap_0 l_request))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "RequestParams Size: " (JR.str (jm_size_0 (jm_keySet_0 (jm_getMap_0 this))))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(defun RequestParams.jinit_1__2 (this l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    (setf (slot-value this 'f_KEY) "Key: ")
    (setf (slot-value this 'f_VALUE) " Value: ")
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_map) (jm_getParameterMap_0 (jm_getRequest_0 l_pageContext)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Request Params Size: " (JR.str (jm_size_0 (jm_keySet_0 (jm_getMap_0 this))))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(unless (fboundp 'jm_setMap_1) (cl-defgeneric jm_setMap_1 (this p1)))
(cl-defmethod jm_setMap_1 ((this RequestParams) l_map)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_map) l_map))))

    
(unless (fboundp 'jm_getMap_0) (cl-defgeneric jm_getMap_0 (this)))
(cl-defmethod jm_getMap_0 ((this RequestParams))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_map)))))

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this RequestParams) l_document)
  (let (l_node l_stringBuffer l_keys l_keyArray l_size l_key l_values l_i)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_node (jm_createElement_1 l_document (RequestData.jstatic_REQUEST)))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (setf l_keys (jm_keySet_0 (JR.lexicalField this 'f_map)))
            (setf l_keyArray (jm_toArray_0 l_keys))
            (setf l_size (length l_keyArray))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (setf l_key (aref l_keyArray l_i))
                (setf l_values (jm_get_1 (JR.lexicalField this 'f_map) l_key))
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_KEY))
                (jm_append_1 l_stringBuffer l_key)
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_VALUE))
                (jm_append_1 l_stringBuffer (aref l_values 0))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "toXmlNode(document)")
                (jm_appendChild_1 l_node (ModDomHelper.jm_createNameValueNodes_4 l_document (RequestData.jstatic_PARAMETER) (JR.newString l_key) (JR.newString (aref l_values 0)))))
                    (setf l_i (JR.i32 (+ l_i 1))))))
            (cl-return-from jreturn l_node)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "toXmlNode(document)" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_toHashMap_0) (cl-defgeneric jm_toHashMap_0 (this)))
(cl-defmethod jm_toHashMap_0 ((this RequestParams))
  (let (l_hashMap l_keys l_keyArray l_size l_stringBuffer l_key l_values l_i)
    (cl-block jreturn
        (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
        (setf l_keys (jm_keySet_0 (JR.lexicalField this 'f_map)))
        (setf l_keyArray (jm_toArray_0 l_keys))
        (setf l_size (length l_keyArray))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (progn
            (setf l_i 0)
            (cl-block jbreak (while (< l_i l_size)
                (cl-block jcontinue
            (setf l_key (aref l_keyArray l_i))
            (setf l_values (jm_get_1 (JR.lexicalField this 'f_map) l_key))
            (jm_put_2 l_hashMap (JR.newString l_key) (JR.newString (aref l_values 0))))
                (setf l_i (JR.i32 (+ l_i 1))))))
        (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
        (jm_append_1 l_stringBuffer "RequestParams: ")
        (jm_append_1 l_stringBuffer (jm_toString_0 (JR.lexicalField this 'f_map)))
        (jm_append_1 l_stringBuffer (JR.unescape "\\ntoHashMap: "))
        (jm_append_1 l_stringBuffer (jm_toString_0 l_hashMap))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "toHashMap()")
        (cl-return-from jreturn l_hashMap))))


(JR.classPackage "RequestParams" "org.allbinary.logic.communication.http.request")

