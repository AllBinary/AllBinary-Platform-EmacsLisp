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
;;;; package servlet.request

(defclass RequestHandler (HttpServlet)
  ((f_logUtil :initform nil)))

(defun RequestHandler.jnew_0 ()
  (let ((this (make-instance 'RequestHandler)))
    (RequestHandler.jinit_0 this)
    this))

(defun RequestHandler.jinit_0 (this)
  (JR.superInit "HttpServlet" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this RequestHandler) l_config)
  (let ()
    (cl-block jreturn
        (JR.superCall (quote HttpServlet) (function jm_init_1) this l_config))))

    
(unless (fboundp 'jm_destroy_0) (cl-defgeneric jm_destroy_0 (this)))
(cl-defmethod jm_destroy_0 ((this RequestHandler))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_processRequest_2) (cl-defgeneric jm_processRequest_2 (this p1 p2)))
(cl-defmethod jm_processRequest_2 ((this RequestHandler) l_request l_response)
  (let (l_out l_workflowInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_setContentType_1 l_response "text/html")
            (setf l_out (jm_getWriter_0 l_response))
            (setf l_workflowInterface (RequestWorkFlowFactory.jm_getInstance_4 l_request l_response (jm_getServletConfig_0 this) (jm_getServletContext_0 this)))
            (if (not (null l_workflowInterface))
                (progn
                (jm_print_1 l_out (jm_process_0 l_workflowInterface))))
            (jm_flush_0 l_out)
            (jm_close_0 l_out)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SERVLETERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Servlet LicensingException" this "processRequest()" l_e)))
            (jm_sendRedirect_1 l_response (slot-value (slot-value (slot-value (JR.lexicalField this 'f_abcs) 'f_globals) 'f_URLGLOBALS) 'f_LICENSEERRORPAGE))))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_SERVLETERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) "Servlet Exception" this "processRequest()" l_e)))
            (jm_sendRedirect_1 l_response (slot-value (slot-value (slot-value (JR.lexicalField this 'f_abcs) 'f_globals) 'f_URLGLOBALS) 'f_ERRORPAGE)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_doGet_2) (cl-defgeneric jm_doGet_2 (this p1 p2)))
(cl-defmethod jm_doGet_2 ((this RequestHandler) l_request l_response)
  (let ()
    (cl-block jreturn
        (jm_processRequest_2 this l_request l_response))))

    
(unless (fboundp 'jm_doPost_2) (cl-defgeneric jm_doPost_2 (this p1 p2)))
(cl-defmethod jm_doPost_2 ((this RequestHandler) l_request l_response)
  (let ()
    (cl-block jreturn
        (jm_processRequest_2 this l_request l_response))))

    
(unless (fboundp 'jm_getServletInfo_0) (cl-defgeneric jm_getServletInfo_0 (this)))
(cl-defmethod jm_getServletInfo_0 ((this RequestHandler))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "WorkFlow Request Handler"))))
(JR.inheritStatics "RequestHandler" "HttpServlet")


(JR.classPackage "RequestHandler" "servlet.request")

