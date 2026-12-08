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
;;;; package admin.tags

(defclass StaticPagesTag (TableTag)
  ((f_logUtil :initform nil)
   (f_xslFile :initform nil)))

    
(defun StaticPagesTag.jnew_0 ()
  (let ((this (make-instance 'StaticPagesTag)))
    (StaticPagesTag.jinit_0 this)
    this))

(defun StaticPagesTag.jinit_0 (this)
  (JR.superInit "TableTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_setTagHelperFactory_1 this (StaticPagesHelperFactory.jnew_0))
        (jm_setTagRequestHelperFactory_1 this (StaticPagesRequestHelperFactory.jnew_0))))
  this)

    
(unless (fboundp 'jm_setXsl_1) (cl-defgeneric jm_setXsl_1 (this p1)))
(cl-defmethod jm_setXsl_1 ((this StaticPagesTag) l_value)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_xslFile) l_value))))

    
(unless (fboundp 'jm_generateStaticPages_0) (cl-defgeneric jm_generateStaticPages_0 (this)))
(cl-defmethod jm_generateStaticPages_0 ((this StaticPagesTag))
  (let (l_anyType l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (StaticPagesRequestHelperFactory.jnew_0) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_helperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_helperClass "generateStaticPages" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to generate staticpages table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generateStaticPages()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_makePublic_0) (cl-defgeneric jm_makePublic_0 (this)))
(cl-defmethod jm_makePublic_0 ((this StaticPagesTag))
  (let (l_anyType l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (StaticPagesRequestHelperFactory.jnew_0) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_helperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_helperClass "makePublic" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to makePublic")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "makePublic()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this StaticPagesTag))
  (let (l_output)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isEnabled_0 this)
                (progn
                (if (not (null (jm_getCommand_0 this)))
                    (progn
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (SearchData.jstatic_GENERATESTATICPAGES)) 0)
                        (progn
                        (jm_put_2 (jm_getPropertiesHashMap_0 this) (slot-value (TransformInfoData.jm_getInstance_0) 'f_TEMPLATEFILENAME) (JR.lexicalField this 'f_xslFile))
                        (setf l_output (jm_generateStaticPages_0 this))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) l_output))))
                        (if (= (jm_compareTo_1 (jm_getCommand_0 this) (SearchData.jstatic_MAKEPUBLIC)) 0)
                        (progn
                        (setf l_output (jm_makePublic_0 this))
                        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGEXTRAOUTPUT))
                            (progn
                            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) l_output))))
                        (progn
                        (cl-return-from jreturn (JR.superCall (quote TableTag) (function jm_doStartTag_0) this)))))))))
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (TableTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StaticPagesTag" "TableTag")


(JR.classPackage "StaticPagesTag" "admin.tags")

