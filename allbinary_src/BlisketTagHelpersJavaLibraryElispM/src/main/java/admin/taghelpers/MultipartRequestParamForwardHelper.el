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
;;;; package admin.taghelpers

(defclass MultipartRequestParamForwardHelper (JObject)
  ((f_logUtil :initform nil)
   (f_pageContext :initform nil)
   (f_requestMapInterface :initform nil)
   (f_page :initform nil)
   (f_command :initform nil)
   (f_paramVector :initform nil)))

    
(defun MultipartRequestParamForwardHelper.jnew_5 (l_parentHelperTag l_page l_command l_paramVector l_pageContext)
  (let ((this (make-instance 'MultipartRequestParamForwardHelper)))
    (MultipartRequestParamForwardHelper.jinit_5 this l_parentHelperTag l_page l_command l_paramVector l_pageContext)
    this))

(defun MultipartRequestParamForwardHelper.jinit_5 (this l_parentHelperTag l_page l_command l_paramVector l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_pageContext) l_pageContext)
        (setf (JR.lexicalField this 'f_page) l_page)
        (setf (JR.lexicalField this 'f_command) l_command)
        (setf (JR.lexicalField this 'f_paramVector) l_paramVector)
        (setf (JR.lexicalField this 'f_requestMapInterface) (jm_getRequestMapInterface_1 (InventoryItemViewParentTagHelper.jm_getInstance_0) l_parentHelperTag))))
  this)

    
(unless (fboundp 'jm_forward_0) (cl-defgeneric jm_forward_0 (this)))
(cl-defmethod jm_forward_0 ((this MultipartRequestParamForwardHelper))
  (let (l_params l_stringBuffer l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_shouldForward_0 this)
                (progn
                (setf l_params (jm_getParams_0 this))
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_page))
                (jm_append_1 l_stringBuffer l_params)
                (jm_forward_1 (JR.lexicalField this 'f_pageContext) (jm_toString_0 l_stringBuffer))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "forward()" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getParams_0) (cl-defgeneric jm_getParams_0 (this)))
(cl-defmethod jm_getParams_0 ((this MultipartRequestParamForwardHelper))
  (let (l_commonSeps l_AMP l_QUESTION l_EQUALS l_hashMap l_stringBuffer l_size l_key l_value l_index)
    (cl-block jreturn
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_AMP (slot-value l_commonSeps 'f_AMPERSAND))
        (setf l_QUESTION (slot-value l_commonSeps 'f_QUESTION))
        (setf l_EQUALS (slot-value l_commonSeps 'f_EQUALS))
        (setf l_hashMap (jm_getRequestHashMap_0 (JR.lexicalField this 'f_requestMapInterface)))
        (setf l_stringBuffer (StringMaker.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_paramVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_key (jm_get_1 (JR.lexicalField this 'f_paramVector) l_index))
            (setf l_value (jm_get_1 l_hashMap l_key))
            (if (/= l_index 0)
                (progn
                (jm_append_1 l_stringBuffer l_AMP))
                (progn
                (jm_append_1 l_stringBuffer l_QUESTION)))
            (jm_append_1 l_stringBuffer l_key)
            (jm_append_1 l_stringBuffer l_EQUALS)
            (jm_append_1 l_stringBuffer l_value))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuffer)))))

    
(unless (fboundp 'jm_shouldForward_0) (cl-defgeneric jm_shouldForward_0 (this)))
(cl-defmethod jm_shouldForward_0 ((this MultipartRequestParamForwardHelper))
  (let (l_hashMap l_requestCommand)
    (cl-block jreturn
        (setf l_hashMap (jm_getRequestHashMap_0 (JR.lexicalField this 'f_requestMapInterface)))
        (setf l_requestCommand (jm_get_1 l_hashMap (GLOBALS2.jstatic_ADMINCOMMAND)))
        (if (or (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (JR.lexicalField this 'f_command)) (and (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_requestCommand)) (= (JR.compareTo (JR.lexicalField this 'f_command) l_requestCommand) 0)))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))


(JR.classPackage "MultipartRequestParamForwardHelper" "admin.taghelpers")

