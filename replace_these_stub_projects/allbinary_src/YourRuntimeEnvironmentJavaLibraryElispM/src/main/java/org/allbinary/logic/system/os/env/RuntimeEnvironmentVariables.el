;;; -*- lexical-binding: t; -*-
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.system.os.env

(defclass RuntimeEnvironmentVariables (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

    
(defun RuntimeEnvironmentVariables.jnew_0 ()
  (let ((this (make-instance 'RuntimeEnvironmentVariables)))
    (RuntimeEnvironmentVariables.jinit_0 this)
    this))

(defun RuntimeEnvironmentVariables.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getTest1_0) (cl-defgeneric jm_getTest1_0 (this)))
(cl-defmethod jm_getTest1_0 ((this RuntimeEnvironmentVariables))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (System.jm_getProperty_1 "java.java.home")))))

    
(unless (fboundp 'jm_getVariable_1) (cl-defgeneric jm_getVariable_1 (this p1)))
(cl-defmethod jm_getVariable_1 ((this RuntimeEnvironmentVariables) l_var)
  (let (l_environmentVariables)
    (cl-block jreturn
        (setf l_environmentVariables (jm_get_0 this))
        (cl-return-from jreturn (jm_getProperty_1 l_environmentVariables l_var)))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this RuntimeEnvironmentVariables))
  (let (l_process l_environmentVariables l_operatingSystemInterface l_osName l_linuxCommand l_windowsCommand l_solarisCommand l_operatingSystems l_processInputStreamReader l_bufferedReader l_keyValuePair l_index l_key l_value)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_process nil)
            (setf l_environmentVariables (Properties.jnew_0))
            (setf l_operatingSystemInterface (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
            (setf l_osName (jm_getName_0 l_operatingSystemInterface))
            (setf l_linuxCommand "env")
            (setf l_windowsCommand "cmd.exe /c set")
            (setf l_solarisCommand l_linuxCommand)
            (setf l_operatingSystems (OperatingSystems.jm_getInstance_0))
            (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_LINUX)) 0)
                (progn
                (setf l_process (jm_exec_1 (Runtime.jm_getRuntime_0) l_linuxCommand)))
                (if (>= (JR.indexOf l_osName (slot-value l_operatingSystems 'f_WINDOWS)) 0)
                (progn
                (setf l_process (jm_exec_1 (Runtime.jm_getRuntime_0) l_windowsCommand)))
                (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_SOLARIS)) 0)
                (progn
                (setf l_process (jm_exec_1 (Runtime.jm_getRuntime_0) l_solarisCommand)))
                (progn
                (JR.throw (JR.newException "Exception"))))))
            (setf l_processInputStreamReader (InputStreamReader.jnew_1 (jm_getInputStream_0 l_process)))
            (setf l_bufferedReader (BufferedReader.jnew_1 l_processInputStreamReader))
            (setf l_keyValuePair nil)
            (cl-block jbreak (while (not (null (setf l_keyValuePair (jm_readLine_0 l_bufferedReader))))
                    (cl-block jcontinue
                (setf l_index (JR.indexOf l_keyValuePair ?\=))
                (setf l_key (JR.substring l_keyValuePair 0 l_index))
                (setf l_value (JR.substring l_keyValuePair (JR.i32 (+ l_index 1))))
                (jm_put_2 l_environmentVariables l_key l_value))))
            (cl-return-from jreturn l_environmentVariables)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "get()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getTempDir_0) (cl-defgeneric jm_getTempDir_0 (this)))
(cl-defmethod jm_getTempDir_0 ((this RuntimeEnvironmentVariables))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (System.jm_getProperty_1 "java.io.tmpdir"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getTempDir()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getLibraryPath_0) (cl-defgeneric jm_getLibraryPath_0 (this)))
(cl-defmethod jm_getLibraryPath_0 ((this RuntimeEnvironmentVariables))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (System.jm_getProperty_1 "java.library.path"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getLibraryPath()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getClassPath_0) (cl-defgeneric jm_getClassPath_0 (this)))
(cl-defmethod jm_getClassPath_0 ((this RuntimeEnvironmentVariables))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (System.jm_getProperty_1 "java.class.path"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getClassPath()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateLibraryPath_1) (cl-defgeneric jm_updateLibraryPath_1 (this p1)))
(cl-defmethod jm_updateLibraryPath_1 ((this RuntimeEnvironmentVariables) l_libPath)
  (let (l_existingPath)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_existingPath (jm_getLibraryPath_0 this))
            (System.jm_setProperty_2 "java.library.path" (JR.concat (JR.concat l_libPath ":") l_existingPath))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "updateLibraryPath()" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getUserHome_0) (cl-defgeneric jm_getUserHome_0 (this)))
(cl-defmethod jm_getUserHome_0 ((this RuntimeEnvironmentVariables))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (System.jm_getProperty_1 "user.home"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getUserHome()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getUserDir_0) (cl-defgeneric jm_getUserDir_0 (this)))
(cl-defmethod jm_getUserDir_0 ((this RuntimeEnvironmentVariables))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn (System.jm_getProperty_1 "user.dir"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getUserDir()" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this RuntimeEnvironmentVariables))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            nil) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "get()" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_setVariable_2) (cl-defgeneric jm_setVariable_2 (this p1 p2)))
(cl-defmethod jm_setVariable_2 ((this RuntimeEnvironmentVariables) l_var l_val)
  (let (l_process l_operatingSystemInterface l_operatingSystems l_osName l_windowsCommand)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_process nil)
            (setf l_operatingSystemInterface (jm_getOperatingSystemInstance_0 (OperatingSystemFactory.jm_getInstance_0)))
            (setf l_operatingSystems (OperatingSystems.jm_getInstance_0))
            (setf l_osName (jm_getName_0 l_operatingSystemInterface))
            (setf l_windowsCommand (JR.concat (JR.concat (JR.concat "cmd.exe /c set" l_var) "=") l_val))
            (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_LINUX)) 0)
                (progn
                (JR.throw (JR.newException "Exception")))
                (if (>= (JR.indexOf l_osName (slot-value l_operatingSystems 'f_WINDOWS)) 0)
                (progn
                (setf l_process (jm_exec_1 (Runtime.jm_getRuntime_0) l_windowsCommand)))
                (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_SOLARIS)) 0)
                (progn
                (JR.throw (JR.newException "Exception")))
                (progn
                (JR.throw (JR.newException "Exception"))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OSERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "setVariable()" l_e))))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "RuntimeEnvironmentVariables" "org.allbinary.logic.system.os.env")

