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

(defclass StaticPagesRequestHelper (AbContext)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)
   (f_request :initform nil)
   (f_storeName :initform nil)
   (f_searchParams :initform nil)
   (f_xslFile :initform nil)))

(JR.registerInterfaces (quote StaticPagesRequestHelper) (quote (TagHelperInterface )))

    
(defun StaticPagesRequestHelper.jnew_2 (l_propertiesHashMap l_pageContext)
  (let ((this (make-instance 'StaticPagesRequestHelper)))
    (StaticPagesRequestHelper.jinit_2 this l_propertiesHashMap l_pageContext)
    this))

(defun StaticPagesRequestHelper.jinit_2 (this l_propertiesHashMap l_pageContext)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbContext" 2 this l_propertiesHashMap l_pageContext)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0))
    
    
    
     nil)
        (setf (JR.lexicalField this 'f_request) (jm_getRequest_0 l_pageContext))
        (setf (JR.lexicalField this 'f_xslFile) (jm_get_1 l_propertiesHashMap (slot-value (TransformInfoData.jm_getInstance_0) 'f_TEMPLATEFILENAME)))
        (jm_getFormData_0 this)))
  this)

    
(unless (fboundp 'jm_getFormData_0) (cl-defgeneric jm_getFormData_0 (this)))
(cl-defmethod jm_getFormData_0 ((this StaticPagesRequestHelper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_storeName) (jm_getParameter_1 (JR.lexicalField this 'f_request) (slot-value (StoreFrontData.jm_getInstance_0) 'f_NAME)))
        (setf (JR.lexicalField this 'f_searchParams) (SearchParams.jnew_1 (JR.lexicalField this 'f_request))))))

    
(unless (fboundp 'jm_email_0) (cl-defgeneric jm_email_0 (this)))
(cl-defmethod jm_email_0 ((this StaticPagesRequestHelper))
  (let (l_storeFrontInterface l_adminEmailSubject l_adminEmailTextBody l_adminBasicEmailInfo l_storeAdminBasicEmailInfo l_storeAdminEmailInfo l_adminEmailInfo l_adminUserEmailEventHandler l_storeAdminUserEmailEventHandler)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGING))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Generated Static Pages Notification Email" this "email")))
            (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.lexicalField this 'f_storeName)))
            (setf l_adminEmailSubject "Generated Static Pages Email Notification")
            (setf l_adminEmailTextBody (JR.concat "Generated static pages for store: " (JR.lexicalField this 'f_storeName)))
            (setf l_adminBasicEmailInfo (AdminEmailInfo.jnew_2 l_adminEmailSubject l_adminEmailTextBody))
            (setf l_storeAdminBasicEmailInfo (StoreEmailInfo.jnew_3 l_storeFrontInterface l_adminEmailSubject l_adminEmailTextBody))
            (setf l_storeAdminEmailInfo (EmailInfo.jnew_1 l_storeAdminBasicEmailInfo))
            (setf l_adminEmailInfo (EmailInfo.jnew_1 l_adminBasicEmailInfo))
            (setf l_adminUserEmailEventHandler (jm_getInstance_2 (AdminUserEmailEventHandlerSingletons.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES)))
            (setf l_storeAdminUserEmailEventHandler (jm_getInstance_3 (StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0) (UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES) (JR.lexicalField this 'f_abeClientInformation) l_storeFrontInterface))
            (jm_receiveEmailInfo_2 l_storeAdminUserEmailEventHandler (UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES) l_storeAdminEmailInfo)
            (jm_receiveEmailInfo_2 l_adminUserEmailEventHandler (UserEmailEventNameData.jstatic_STOREGENERATINGSTATICPAGES) l_adminEmailInfo)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_EMAILLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "email" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_generateStaticPages_0) (cl-defgeneric jm_generateStaticPages_0 (this)))
(cl-defmethod jm_generateStaticPages_0 ((this StaticPagesRequestHelper))
  (let (l_contentType l_searchRequest l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_contentType (jm_get_1 (AcceptableResponseGenerator.jm_getInstance_0) (JR.lexicalField this 'f_request)))
            (setf l_searchRequest (SearchRequest.jnew_6 nil (JR.lexicalField this 'f_searchParams) (JR.lexicalField this 'f_xslFile) l_contentType (jm_getPropertiesHashMap_0 this) (jm_getPageContext_0 this)))
            (setf l_success (jm_generateAll_1 (ProductListingFactory.jm_getInstance_1 l_searchRequest) (JR.lexicalField this 'f_storeName)))
            (jm_email_0 this)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "generateStaticPages()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to generate staticpages table")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "generateStaticPages()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_makePublic_0) (cl-defgeneric jm_makePublic_0 (this)))
(cl-defmethod jm_makePublic_0 ((this StaticPagesRequestHelper))
  (let (l_storeFrontInterface l_fromAbPath l_toAbPath l_success l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (JR.lexicalField this 'f_storeName)))
            (setf l_fromAbPath (AbPath.jnew_2 (JR.concat (jm_getTestHtmlPath_0 l_storeFrontInterface) (jm_getStaticPath_0 l_storeFrontInterface)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (setf l_toAbPath (AbPath.jnew_2 (JR.concat (JR.concat (JR.concat (URLGLOBALS.jm_getWebappPath_0) (jm_getName_0 l_storeFrontInterface)) (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)) (jm_getStaticPath_0 l_storeFrontInterface)) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
            (jm_copy_2 (FileUtil.jm_getInstance_0) l_fromAbPath l_toAbPath)
            (setf l_success "Made Public")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGS))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_success this "makePublic()")))
            (cl-return-from jreturn l_success)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to makePublic")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "makePublic()" l_e)))
            (cl-return-from jreturn l_error))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "StaticPagesRequestHelper" "AbContext")
(JR.inheritStatics "StaticPagesRequestHelper" "TagHelperInterface")


(JR.classPackage "StaticPagesRequestHelper" "admin.taghelpers")

