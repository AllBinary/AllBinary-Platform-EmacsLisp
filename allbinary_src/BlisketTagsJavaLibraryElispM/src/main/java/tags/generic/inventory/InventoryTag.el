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
;;;; package tags.generic.inventory

(defclass InventoryTag (StoreValidationTransformTag)
  ((f_logUtil :initform nil)))

    
(defun InventoryTag.jnew_0 ()
  (let ((this (make-instance 'InventoryTag)))
    (InventoryTag.jinit_0 this)
    this))

(defun InventoryTag.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "StoreValidationTransformTag" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)))
  this)

    
(unless (fboundp 'jm_search_0) (cl-defgeneric jm_search_0 (this)))
(cl-defmethod jm_search_0 ((this InventoryTag))
  (let (l_anyType l_addressHelperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (InventoryHelperFactory.jnew_0) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_addressHelperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_addressHelperClass "search" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to search Inventory by keyword")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "search()" l_e)))
            (condition-case jcaught (progn
                (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_error "<br>"))
                (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat (JR.concat "Exception: " (JR.str l_e)) "<br>"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LICENSINGERROR))
                    (progn
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) "Exception in Exception Handling" this "search()" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_viewSummary_0) (cl-defgeneric jm_viewSummary_0 (this)))
(cl-defmethod jm_viewSummary_0 ((this InventoryTag))
  (let (l_anyType l_helperClass l_method l_result l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (InventoryHelperFactory.jnew_0) (jm_getPropertiesHashMap_0 this) (JR.lexicalField this 'f_pageContext)))
            (setf l_helperClass (JR.className l_anyType))
            (setf l_method (jm_getMethod_2 l_helperClass "viewSummary" nil))
            (setf l_result (jm_invoke_2 l_method l_anyType nil))
            (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed to View Summary")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SQLTAGSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "viewSummary()" l_e)))
            (condition-case jcaught (progn
                (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat l_error "<br>"))
                (jm_print_1 (jm_getOut_0 (JR.lexicalField this 'f_pageContext)) (JR.concat (JR.concat "Exception: " (JR.str l_e)) "<br>"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LICENSINGERROR))
                    (progn
                    (jm_put_4 (JR.lexicalField this 'f_logUtil) "Exception in Exception Handling" this "viewSummary())" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this InventoryTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null (jm_getCommand_0 this)))
                (progn
                (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_SEARCH)) 0)
                    (progn
                    (jm_setName_1 this "Basic Search Inventory View")
                    (jm_setObjectFile_1 this "views.generic.inventory.AutoSearchValidationInventoryView")
                    (jm_search_0 this)
                    (cl-return-from jreturn (StoreValidationTransformTag.jstatic_EVAL_BODY_INCLUDE)))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_VIEWSUMMARY)) 0)
                    (progn
                    (jm_setName_1 this "Basic Inventory View")
                    (jm_setObjectFile_1 this "views.generic.inventory.AutoValidationInventoryView")
                    (jm_viewSummary_0 this)
                    (cl-return-from jreturn (StoreValidationTransformTag.jstatic_EVAL_BODY_INCLUDE)))
                    (if (= (jm_compareTo_1 (jm_getCommand_0 this) (GLOBALS2.jstatic_VIEW)) 0)
                    (progn
                    (jm_setName_1 this "Basic Inventory View")
                    (jm_setObjectFile_1 this "views.generic.inventory.AutoValidationInventoryView")
                    (cl-return-from jreturn (JR.superCall (quote StoreValidationTransformTag) (function jm_doStartTag_0) this)))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "No Such View Command: " (JR.str (jm_getCommand_0 this)))))))))))
            (JR.throw (JR.newException "Exception" "Command Null"))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "InventoryTag" "StoreValidationTransformTag")


(JR.classPackage "InventoryTag" "tags.generic.inventory")

