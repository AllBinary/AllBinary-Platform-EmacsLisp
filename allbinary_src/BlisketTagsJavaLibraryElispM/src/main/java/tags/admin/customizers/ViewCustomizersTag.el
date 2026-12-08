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
;;;; package tags.admin.customizers

(defclass ViewCustomizersTag (StoreValidationTransformTag)
  ())

    
(defun ViewCustomizersTag.jnew_0 ()
  (let ((this (make-instance 'ViewCustomizersTag)))
    (ViewCustomizersTag.jinit_0 this)
    this))

(defun ViewCustomizersTag.jinit_0 (this)
  (JR.superInit "StoreValidationTransformTag" 0 this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_doStartTag_0) (cl-defgeneric jm_doStartTag_0 (this)))
(cl-defmethod jm_doStartTag_0 ((this ViewCustomizersTag))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setName_1 this "Add Validation Customizers View")
            (jm_setObjectFile_1 this "views.admin.customizers.CustomizersValidationView")
            (cl-return-from jreturn (JR.superCall (quote StoreValidationTransformTag) (function jm_doStartTag_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (AbResponseHandler.jm_sendJspTagRedirect_2 (JR.lexicalField this 'f_pageContext) l_e)
            (cl-return-from jreturn (StoreValidationTransformTag.jstatic_SKIP_BODY)))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ViewCustomizersTag" "StoreValidationTransformTag")


(JR.classPackage "ViewCustomizersTag" "tags.admin.customizers")

